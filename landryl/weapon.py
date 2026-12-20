"""Weapon model and layout of the tooltip.

Widths come from the resource pack fonts (`font.py`), so right alignment, centering and
word wrapping stay correct for any name or number.
The tooltip lists enchantments and substats and, when the item has a description (lore),
ends with it and the drop info.

A weapon is given empty: the player fills its slots later.
- 5 enchantment slots (diamond frames): enchantment and level
- substat slots, as many as the tier gives (TIERS): any substat of the catalog, rolled when it
  is placed. The definition gives the ranges of the substats it names; the others take their
  starting ranges (SOLIS_RANGES). Apex weapons are given with their substats, at a fixed value,
  and have no other.

Three data levels:
- model     (storage weapons:db models.<id>)  same for every copy, changes only on build + /reload
- instance  (item custom_data.weapon)         slot contents, uid
- player    (scoreboards weapons.*)           recomputed when the held weapon changes
"""

import math
import re
from typing import Any, Literal

from beet import ErrorMessage
from pydantic import BaseModel, ConfigDict, Field, ValidationError, field_validator, model_validator

from .abilities import MOTION_ENCHANTMENT
from .font import FontMetrics, MissingGlyph
from .glyphs import ELEMENT_CHARS, EMPTY_LABEL, F_ELEMENT, F_ENCHANT_ICON, F_ENCHANT_LABEL, Vanilla
from .combat import RIGHT_CLICK_ITEM, SKILL_CAP, SPEED_TIERS, dps, hits_label, speed_tier
from .identifications import BASE_ELEMENTS, DAMAGE_TYPES, ELEMENTS, IDENTIFICATIONS, SKILLS, Identification, damage_element, damage_rule_error, identification_key, roll_limit
from .item_icon import EMBLEM_ICON, emblem_font, item_model

__all__ = [
    "Weapon", "Armour", "Layout", "Tooltip", "ENCHANT_SLOTS", "MAX_LEVEL", "STORAGE", "SAVE_MODIFIER", "UID_MODIFIER", "UID_BASE", "TIERS",
    "ENCHANTMENTS_MODIFIER", "enchantments_modifier", "skill_points", "style_components",
    "ARCHETYPES", "ARMOUR_SLOTS", "CATEGORIES", "BASE_MODEL", "category_damage", "create_weapon", "create_armour", "model_data", "new_instance", "sample_instance", "instance_texts", "value_characters",
    "RAW_TIER_SHARE", "SOLIS_RANGES", "RAW_DAMAGE_SHARE", "picker_stats",
    "save_modifier", "uid_modifier", "lore_modifier", "lore_modifier_name", "loot_table",
]

ENCHANT_SLOTS = 5
MAX_LEVEL = 10  # enchantment levels, shown as roman numerals
BASE_MODEL = f"minecraft:item/{RIGHT_CLICK_ITEM}"  # how a weapon without model=... looks: its base item
STORAGE = "weapons:tmp"  # scratch storage of the commands (instance, texts, macro arguments)
SAVE_MODIFIER = "weapons:instance/save"
UID_MODIFIER = "weapons:instance/uid"
# The number of a copy (custom_data.weapon.uid) tells the pack that the held or worn item
# changed: two copies must never share one. Numbers start above UID_BASE: the first counter
# could repeat them, so a copy numbered below takes a new number when it is held or worn
# (weapons:player/check).
UID_BASE = 1000000
ENCHANTMENTS_MODIFIER = "weapons:instance/enchantments"  # armour: real enchantments from weapons:tmp real_enchantments
RE_DAMAGE = re.compile(r"(\d+)-(\d+)")
RE_STAT = re.compile(r"([+-]?\d+)(\D.*)?")  # "+28%" → 28 and "%", "+3/5s" → 3 and "/5s"

Tier = Literal["cinis", "viridis", "aether", "arcanum", "solis", "apex"]
ArmourSlot = Literal["helmet", "chestplate", "leggings", "boots"]
Archetype = Literal["vigor", "fluxus", "mens", "aegis", "celer"]
Skill = Literal["strength", "dexterity", "intelligence", "defence", "agility"]
Category = Literal["acies", "gladius", "gravis", "hasta", "telum", "focus"]
DamageType = Literal["earth", "thunder", "water", "fire", "air", "light", "darkness", "elemental"]

# Tiers 1-6, in order (the emblem frame follows the tier: frame 0-5). Per tier: substat
# slots (Apex: its whole pool, fixed), name color, light color (type banner, DPS, dividers,
# major ID), element pill, frame of the filled enchantment slots, tooltip_style (the rarity
# style of the tooltip GUI with the same colour; Viridis has no green one and uses the normal
# background)
TIERS: dict[str, dict[str, Any]] = {
    "cinis": {"slots": 3, "main": "#AAAAAA", "light": "#D8D8D8", "pill": "#D8D8D8", "frame": 0xE000, "style": "normal"},
    "viridis": {"slots": 4, "main": "#55FF55", "light": "#B8FFB8", "pill": "#C4FFC4", "frame": 0xE006, "style": "normal"},
    "aether": {"slots": 5, "main": "#55FFFF", "light": "#B8FFFF", "pill": "#C4FFFF", "frame": 0xE003, "style": "legendary"},
    "arcanum": {"slots": 6, "main": "#AA00AA", "light": "#E2A6E2", "pill": "#E8B4E8", "frame": 0xE005, "style": "mythic"},
    "solis": {"slots": 7, "main": "#FFFF55", "light": "#FFFFB8", "pill": "#FFFFC4", "frame": 0xE001, "style": "unique"},
    "apex": {"slots": None, "main": "#FF5C5C", "light": "#FFC4C4", "pill": "#FFCCCC", "frame": 0xE004, "style": "fabled"},
}
# Armour per tier (docs/armour): average Health of a piece (Cinis 50 → Solis 750, linear; × the
# slot share of ARMOUR_SLOTS), and the skill
# point block: primary and secondary points, tertiary range (Apex: both fixed by the definition)
for _tier, _health, _skills in [("cinis", 50, (11, 8, 4, 6)), ("viridis", 225, (15, 11, 6, 8)), ("aether", 400, (20, 14, 7, 11)),
                                ("arcanum", 575, (24, 17, 9, 13)), ("solis", 750, (28, 20, 10, 15)), ("apex", None, None)]:
    TIERS[_tier]["health"] = _health
    TIERS[_tier]["skills"] = _skills
ARCHETYPES = {"vigor": "strength", "fluxus": "dexterity", "mens": "intelligence", "aegis": "defence", "celer": "agility"}
# armour slots: emblem sprite (no model), equipment slot, base item (leather, dyed in the tier
# colour), share of the tier's Health (helmet and boots less, chestplate and leggings more)
ARMOUR_SLOTS = {
    "helmet": {"sprite": 0, "equip": "head", "item": "leather_helmet", "health": 0.8},
    "chestplate": {"sprite": 1, "equip": "chest", "item": "leather_chestplate", "health": 1.2},
    "leggings": {"sprite": 2, "equip": "legs", "item": "leather_leggings", "health": 1.2},
    "boots": {"sprite": 3, "equip": "feet", "item": "leather_boots", "health": 0.8},
}
EMPTY_FRAME = 0xE007  # gray diamond of an empty enchantment slot
# Weapon categories (docs/items): emblem icon (tooltip/emblem/sprite, row 0) when the weapon has
# no model, allowed attack speeds, reference attack speed, and base damage per hit at that speed for Cinis and Solis
# (Viridis, Aether, Arcanum in between, linear; another speed keeps the DPS: × its ticks / the
# reference ticks). Apex weapons give their damage. `weapons`: what belongs to the category
# (shown in the skill tree list).
CATEGORIES: dict[str, dict[str, Any]] = {
    "acies": {"sprite": 5, "speeds": ("Very Fast", "Super Fast"), "speed": "Super Fast", "cinis": (10, 14), "solis": (100, 130), "weapons": "fists, claws, daggers, short swords"},
    "gladius": {"sprite": 5, "speeds": ("Normal", "Fast"), "speed": "Fast", "cinis": (18, 24), "solis": (180, 230), "weapons": "longswords, katanas, sabres, rapiers"},
    "gravis": {"sprite": 7, "speeds": ("Super Slow", "Slow"), "speed": "Very Slow", "cinis": (55, 75), "solis": (550, 750), "weapons": "greatswords, axes, hammers, maces"},
    "hasta": {"sprite": 8, "speeds": ("Slow", "Normal"), "speed": "Normal", "cinis": (22, 30), "solis": (220, 300), "weapons": "spears, halberds, scythes, tridents"},
    "telum": {"sprite": 4, "speeds": ("Slow", "Fast"), "speed": "Normal", "cinis": (20, 28), "solis": (200, 280), "weapons": "bows, crossbows, throwing weapons"},
    "focus": {"sprite": 6, "speeds": ("Normal", "Fast"), "speed": "Normal", "cinis": (22, 30), "solis": (220, 300), "weapons": "staffs, wands, grimoires, relics"},
}
TIER_STEP = {"cinis": 0, "viridis": 1, "aether": 2, "arcanum": 3, "solis": 4}


def category_damage(category: str, tier: str, speed: str) -> tuple[int, int]:
    """Base damage per hit of a weapon of that category, tier and attack speed."""
    data = CATEGORIES[category]
    step = TIER_STEP[tier]
    ticks = SPEED_TIERS[speed_tier(speed)][1] / SPEED_TIERS[speed_tier(data["speed"])][1]
    low = (data["cinis"][0] + (data["solis"][0] - data["cinis"][0]) * step / 4) * ticks
    high = (data["cinis"][1] + (data["solis"][1] - data["cinis"][1]) * step / 4) * ticks
    return math.floor(low + 0.5), math.floor(high + 0.5)


# Every item can have every substat of the catalog (landryl/identifications.py; the admin panel
# lists them): the ones its definition names, with the ranges it gives, and the others with the
# starting ranges of docs/sub-effects ("Ranges", Decided for Solis). A raw value of a lower tier
# is the Solis range times RAW_TIER_SHARE; a percent and the Attack Speed tier stay as they are.
# An Apex item has its fixed substats and no other.
RAW_TIER_SHARE = {"cinis": 0.2, "viridis": 0.4, "aether": 0.6, "arcanum": 0.8, "solis": 1.0}
SOLIS_RANGES: dict[str, tuple[int, int]] = {
    **{f"{element}Damage": (5, 30) for element in BASE_ELEMENTS},
    "lightDamage": (10, 45),
    "darknessDamage": (10, 45),
    "rawAttackSpeed": (1, 1),
    "criticalRate": (2, 5),
    "criticalDamageBonus": (5, 15),
    "spellCost": (-3, -10),
    "spellCooldown": (-3, -10),
    "spellDuration": (5, 20),
    "spellRange": (5, 20),
    "spellEfficiency": (5, 20),
    "spellHoming": (5, 20),
    "rawMaxMana": (15, 35),
    "manaSteal": (5, 12),
    "manaRegen": (5, 15),
    **{f"{element}Defence": (5, 20) for element in ELEMENTS},
    "rawHealth": (150, 350),
    "healthRegen": (5, 20),
    "healthRegenRaw": (20, 50),
    "lifeSteal": (30, 80),
    "healingEfficiency": (5, 20),
}
# the raw damage of an element: these percents of the base damage per hit of a Solis weapon (a
# weapon: its own category and attack speed; armour: a Solis weapon at Normal speed, the mean of
# the categories)
RAW_DAMAGE_SHARE = (8, 12)
ARMOUR_RAW_BASE = sum(sum(category_damage(name, "solis", "Normal")) / 2 for name in CATEGORIES) / len(CATEGORIES)
# icon of each damage type: character and font (the base elements are the tooltip GUI's,
# Light, Darkness and Elemental ours, drawn by tools/build_resource_pack.py in the same style)
ELEMENT_GLYPHS = {
    "earth": ("\ue000", "minecraft:tooltip/attribute/sprite"), "thunder": ("\ue001", "minecraft:tooltip/attribute/sprite"),
    "water": ("\ue002", "minecraft:tooltip/attribute/sprite"), "fire": ("\ue003", "minecraft:tooltip/attribute/sprite"),
    "air": ("\ue004", "minecraft:tooltip/attribute/sprite"),
    **{element: (char, F_ELEMENT) for element, char in ELEMENT_CHARS.items()},
}
SPEED_ICON = 0xE007
HEART_ICON = 0xE006  # tooltip/attribute/sprite: armour Health
# icons of tooltip/requirement/sprite
CHECK_ICON = 0xE006
EMPTY_ICON = 0xE005

C_WHITE = "#FCFCFC"
C_GRAY = "#AEAEAE"
C_DARK = "#4E4E4E"
C_GREEN = "#83F7C6"
C_RED = "#FFB0B0"
C_ZERO = "#5C5C5C"
C_DESCRIPTION = "#AAAAAA"

F_DEFAULT = "minecraft:default"
F_TEXT = "minecraft:language/landryl"
F_BIG = "minecraft:offset/landryl_quad/12"
F_SPACE = "minecraft:space"
F_ATTRIBUTE = "minecraft:tooltip/attribute/sprite"
F_REQ_FRAME = "minecraft:tooltip/requirement/frame"
F_EMBLEM_FRAME = "minecraft:tooltip/emblem/frame"
F_REQ_ICON = "minecraft:tooltip/requirement/sprite"
F_BOX = "minecraft:banner/box"

# layout (px), tuned on the reference tooltips
EMBLEM_X = -16  # the emblem has a transparent margin on the left
NAME_X = 41  # start of name, banners and elements
ICON_X = 3  # indent of the speed/damage icons
TEXT_X = 15  # start of the text next to those icons
AFTER_DAMAGE = 6  # gap between a damage value and the next icon
SLOT_STEP = 32  # distance between enchantment frames
SLOT_SIDE = 24  # width of a frame
FRAME_CENTER = 11.5  # horizontal center of the diamond inside its 24px frame
ENCHANT_ICON_X = 4  # the 16px icon cell, centered in the frame
MIN_GAP = 6  # minimum gap between a label and a right-aligned value

ROMAN = ["", "I", "II", "III", "IV", "V", "VI", "VII", "VIII", "IX", "X"]

Segment = dict[str, Any]
Line = dict[str, Any]


# ------------------------------------------------------------------ Model


def _key(name: str) -> str:
    return re.sub(r"[^a-z0-9]+", "_", name.lower()).strip("_")


def _stat_value(text: str) -> tuple[int, str]:
    found = RE_STAT.fullmatch(text)
    return int(found.group(1)), found.group(2) or ""


def _signed(value: Any) -> str:
    if isinstance(value, bool):
        raise ValueError("expected a number or a text, not True/False")
    if isinstance(value, (int, float)):
        return f"{value:+g}"
    return str(value)


class Stat(BaseModel):
    name: str
    min: str
    max: str
    color: Literal["green", "red"]

    @field_validator("min", "max")
    @classmethod
    def _numeric(cls, value: str) -> str:
        if not RE_STAT.fullmatch(value):
            raise ValueError(f"expected a signed number with an optional unit like '+28%', not {value!r}")
        return value

    @model_validator(mode="after")
    def _same_sign(self) -> "Stat":
        (a, unit_a), (b, unit_b) = _stat_value(self.min), _stat_value(self.max)
        if a * b < 0:
            raise ValueError(f"{self.name}: min and max must have the same sign ({self.min}, {self.max})")
        if unit_a != unit_b:
            raise ValueError(f"{self.name}: min and max must have the same unit ({self.min}, {self.max})")
        return self

    @property
    def key(self) -> str:
        """Name in snake_case; the raw "<Element> Damage" gets "_raw", since the % one has the
        same name (fire_damage and fire_damage_raw)."""
        raw = self.unit == "" and self.name.lower().endswith(" damage")
        return _key(self.name) + ("_raw" if raw else "")

    @property
    def good(self) -> bool:
        """True if it is a benefit (green)."""
        return self.color == "green"

    @property
    def unit(self) -> str:
        return _stat_value(self.min)[1]

    @property
    def bounds(self) -> tuple[int, int]:
        """Roll range, lowest first."""
        a, b = _stat_value(self.min)[0], _stat_value(self.max)[0]
        return min(a, b), max(a, b)


class MajorId(BaseModel):
    name: str
    text: str


class Drop(BaseModel):
    source: str
    min_level: int
    max_level: int


class _Item(BaseModel):
    """What weapons and armour share: tier, look, substat pool, lore. No required level and no
    upgrades (docs/items); items are unbreakable."""

    model_config = ConfigDict(extra="forbid")

    name: str
    tier: Tier
    item: str | None = None  # base Minecraft item
    model: str | None = None  # item model (e.g. minecraft:item/cit/false_orb_of_dominance): hotbar + emblem icon
    shiny: bool = False
    emblem_shape: int = Field(0, ge=0, le=5)  # emblem frame shape; its level is the tier
    # the substats a copy can have: the definition names some, with their ranges (Apex: its
    # fixed substats, the only ones); create_weapon and create_armour add the rest of the catalog
    stats: list[Stat] = []
    major_id: MajorId | None = None
    lore: str | None = None  # optional description, shown at the bottom of the tooltip
    drop: Drop | None = None
    min_width: int = 162
    # set by the forge: the same definition at another tier (the admin panel changes the tier
    # of a copy by switching it to that variant, weapons:tier/set); id <base>__<tier>
    variant: bool = False

    @property
    def base_id(self) -> str:
        return re.sub(r"[^a-z0-9_]+", "_", self.name.lower()).strip("_")

    @property
    def id(self) -> str:
        return f"{self.base_id}__{self.tier}" if self.variant else self.base_id

    @property
    def substat_slots(self) -> int:
        """Substat slots of the tier; an Apex item has one per fixed substat."""
        slots = TIERS[self.tier]["slots"]
        return len(self.stats) if slots is None else slots

    @property
    def fixed(self) -> bool:
        """Apex: substats (and armour skill points) given with the item, fixed."""
        return TIERS[self.tier]["slots"] is None

    @property
    def identifications(self) -> dict[str, str]:
        """Stat key of the pool → sub effect key (landryl/identifications.py)."""
        return {stat.key: identification_key(stat.name, stat.unit) for stat in self.stats}

    @field_validator("major_id", mode="before")
    @classmethod
    def _major_id(cls, value: Any) -> Any:
        if isinstance(value, (tuple, list)) and len(value) == 2:
            return {"name": value[0], "text": value[1]}
        return value

    @field_validator("drop", mode="before")
    @classmethod
    def _drop(cls, value: Any) -> Any:
        if isinstance(value, (tuple, list)) and len(value) == 3:
            return {"source": value[0], "min_level": value[1], "max_level": value[2]}
        return value

    @field_validator("stats", mode="before")
    @classmethod
    def _stats(cls, value: Any) -> Any:
        if not isinstance(value, (list, tuple)):
            return value
        result = []
        for row in value:
            if isinstance(row, dict):
                result.append(row)
                continue
            if not isinstance(row, (list, tuple)) or len(row) not in (2, 3, 4):
                raise ValueError(f"each stat is (name, min, max), (name, min, max, color) or, on Apex items, (name, value): {row!r}")
            if len(row) == 2:
                row = (row[0], row[1], row[1])
            name, low, high = str(row[0]), _signed(row[1]), _signed(row[2])
            color = row[3] if len(row) == 4 else _colour(name, low)
            result.append({"name": name, "min": low, "max": high, "color": color})
        return result

    @model_validator(mode="after")
    def _pool(self) -> "_Item":
        keys = [stat.key for stat in self.stats]
        repeated = sorted({key for key in keys if keys.count(key) > 1})
        if repeated:
            raise ValueError(f"repeated stats: {repeated}")
        found: dict[str, str] = {}
        for stat in self.stats:
            key = identification_key(stat.name, stat.unit)
            if key in found:
                raise ValueError(f"{stat.name!r} and {found[key]!r} are the same sub effect ({key})")
            found[key] = stat.name
        if self.fixed:
            moving = [stat.name for stat in self.stats if stat.bounds[0] != stat.bounds[1]]
            if moving:
                raise ValueError(f"Apex substats are fixed, give one value like ('Fire Damage', '+30%'): {moving}")
            if len(self.stats) > 12:
                raise ValueError(f"an Apex item has at most 12 substats, not {len(self.stats)}")
        return self


class Weapon(_Item):
    kind: Literal["weapon"] = "weapon"
    category: Category
    speed: str | None = None  # attack speed tier (SPEED_TIERS); default: the category's
    # base damage per hit: element → "min-max", or just the elements (one name or a list) to take
    # the category's damage for the tier and speed, split evenly between them (not on Apex)
    damage: dict[DamageType, str] | list[DamageType] = {}

    @property
    def speed_tier(self) -> int:
        return speed_tier(self.speed)

    @property
    def shown_model(self) -> str:
        """The model the weapon is drawn with: its own, or the one of the base item."""
        return self.model or BASE_MODEL

    @property
    def damage_ranges(self) -> dict[str, tuple[int, int]]:
        """Base damage per element: element → (min, max)."""
        ranges = {}
        for element, damage_range in self.damage.items():
            low, high = damage_range.split("-")
            ranges[element] = (int(low), int(high))
        return ranges

    @field_validator("damage", mode="before")
    @classmethod
    def _damage_text(cls, value: Any) -> Any:
        if isinstance(value, str):
            return [value]
        return {k: str(v) for k, v in value.items()} if isinstance(value, dict) else value

    @model_validator(mode="after")
    def _weapon(self) -> "Weapon":
        self.speed = SPEED_TIERS[speed_tier(self.speed or CATEGORIES[self.category]["speed"])][0]
        if isinstance(self.damage, list):
            if self.fixed:
                raise ValueError("an Apex weapon gives its base damage: damage={'fire': '300-375'}")
            if not self.damage:
                raise ValueError("give the elements of the damage, e.g. damage='fire'")
            low, high = category_damage(self.category, self.tier, self.speed)
            count = len(self.damage)
            self.damage = {element: f"{math.floor(low / count + 0.5)}-{math.floor(high / count + 0.5)}" for element in self.damage}
        self.damage = _damage_rules(self.damage)
        low, high = (speed_tier(name) for name in CATEGORIES[self.category]["speeds"])
        if not low <= self.speed_tier <= high:
            raise ValueError(f"{self.category.capitalize()} weapons go from {SPEED_TIERS[low][0]} to {SPEED_TIERS[high][0]}, not {self.speed}")
        # every weapon attacks with right click (and holding it), read from the carrot_on_a_stick
        # "used" statistic
        if self.item not in (None, RIGHT_CLICK_ITEM, f"minecraft:{RIGHT_CLICK_ITEM}"):
            raise ValueError(f"weapons attack with right click: the item must be {RIGHT_CLICK_ITEM}")
        self.item = RIGHT_CLICK_ITEM
        return self


def _damage_rules(value: dict[str, str]) -> dict[str, str]:
    """Ranges are "min-max"; the damage types follow the rules of damage_rule_error, and the
    five base elements together become Elemental (their ranges added up)."""
    for element, damage_range in value.items():
        if not RE_DAMAGE.fullmatch(damage_range):
            raise ValueError(f"damage {element!r}: expected 'min-max' like '300-375', not {damage_range!r}")
    error = damage_rule_error(set(value))
    if error:
        raise ValueError(error)
    if all(element in value for element in BASE_ELEMENTS):
        ranges = [tuple(int(n) for n in value[element].split("-")) for element in BASE_ELEMENTS]
        value = {"elemental": f"{sum(low for low, _ in ranges)}-{sum(high for _, high in ranges)}"}
    return value


class Armour(_Item):
    """An armour piece (docs/armour): element, Health by tier, skill point block."""

    kind: Literal["armour"] = "armour"
    slot: ArmourSlot
    element: list[DamageType]
    archetype: Archetype
    # Apex only: the three skill points, fixed, e.g. {"strength": 30, "defence": 25, "agility": 15},
    # and the Health of the piece (other tiers: TIERS)
    skills: dict[Skill, int] | None = None
    health: int | None = None

    @property
    def primary(self) -> str:
        return ARCHETYPES[self.archetype]

    @property
    def skill_lines(self) -> list[tuple[str, int]] | None:
        """Apex: (stat, points) in tooltip order, the archetype's stat first."""
        if self.skills is None:
            return None
        return [(self.primary, self.skills[self.primary])] + [(k, v) for k, v in self.skills.items() if k != self.primary]

    @field_validator("element", mode="before")
    @classmethod
    def _element_list(cls, value: Any) -> Any:
        return [value] if isinstance(value, str) else value

    @field_validator("element")
    @classmethod
    def _element_rules(cls, value: list[str]) -> list[str]:
        """Same rules as the damage of a weapon; the five base elements become Elemental."""
        if not value:
            raise ValueError("an armour piece has at least one element")
        error = damage_rule_error(set(value))
        if error:
            raise ValueError(error)
        if all(element in value for element in BASE_ELEMENTS):
            return ["elemental"]
        return [element for element in DAMAGE_TYPES if element in value]

    @model_validator(mode="after")
    def _armour(self) -> "Armour":
        if self.fixed:
            if self.skills is None or len(self.skills) != 3:
                raise ValueError("an Apex armour piece gives its three skill points: skills={'strength': 30, 'defence': 25, 'agility': 15}")
            if self.primary not in self.skills:
                raise ValueError(f"the {self.archetype} archetype's stat, {self.primary}, must be one of the three skills")
            if any(points < 0 or points > SKILL_CAP for points in self.skills.values()):
                raise ValueError(f"skill points go from 0 to {SKILL_CAP}")
            if self.health is None:
                raise ValueError("an Apex armour piece gives its Health: health=900")
        else:
            if self.skills is not None:
                raise ValueError("only Apex armour has fixed skills: the secondary is chosen by the player, the tertiary rolled")
            if self.health is not None:
                raise ValueError(f"the Health of a {self.tier} piece comes from its tier and slot; only Apex gives its own")
            self.health = math.floor(TIERS[self.tier]["health"] * ARMOUR_SLOTS[self.slot]["health"] + 0.5)
        if self.item is None:
            self.item = ARMOUR_SLOTS[self.slot]["item"]
        return self


def _validate(cls: type[_Item], data: dict[str, Any]) -> _Item:
    try:
        return cls.model_validate(data)
    except ValidationError as exc:
        name = data.get("name", "?")
        details = "\n".join(f"  - {'.'.join(map(str, e['loc'])) or '(item)'}: {e['msg']}" for e in exc.errors())
        raise ErrorMessage(f"Error in {cls.__name__.lower()} {name!r}:\n{details}") from None


def create_weapon(data: dict[str, Any]) -> Weapon:
    weapon = _validate(Weapon, data)
    low, high = category_damage(weapon.category, "solis", weapon.speed)
    return _with_catalog(weapon, (low + high) / 2)


def create_armour(data: dict[str, Any]) -> Armour:
    return _with_catalog(_validate(Armour, data), ARMOUR_RAW_BASE)


def _colour(name: str, low: str) -> str:
    """Green for a benefit (a positive value), red otherwise; the opposite for Spell Cost and
    Spell Cooldown, where less is better."""
    good = not low.startswith("-")
    if name.lower().endswith(("cost", "cooldown")):
        good = not good
    return "green" if good else "red"


def _whole(value: float) -> int:
    """Rounded half away from zero, 1 at least (with its sign)."""
    whole = max(1, math.floor(abs(value) + 0.5))
    return whole if value > 0 else -whole


def _starting_stat(identification: Identification, tier: str, base_damage: float) -> Stat:
    """A substat of the catalog at its starting range for the tier (SOLIS_RANGES; the raw
    damage of an element from `base_damage`, a Solis weapon's base damage per hit)."""
    share = RAW_TIER_SHARE[tier]
    if identification.key.startswith("raw") and damage_element(identification.key):
        ends = [base_damage * percent / 100 * share for percent in RAW_DAMAGE_SHARE]
    else:
        ends = list(SOLIS_RANGES[identification.key])
        if identification.unit not in ("%", " tier"):
            ends = [end * share for end in ends]
    low, high = (f"{_whole(end):+d}{identification.unit}" for end in ends)
    return Stat(name=identification.label, min=low, max=high, color=_colour(identification.label, low))


def _with_catalog(item: _Item, base_damage: float) -> _Item:
    """The item with every substat of the catalog: its own first, as its definition gives
    them, then the others at their starting ranges. An Apex item keeps its fixed ones only."""
    if item.fixed:
        return item
    own = {identification_key(stat.name, stat.unit) for stat in item.stats}
    item.stats = [*item.stats, *(_starting_stat(found, item.tier, base_damage) for found in IDENTIFICATIONS if found.key not in own)]
    return item


def picker_stats(item: _Item) -> list[tuple[Stat, str | None]]:
    """The substats of an item in the order of the catalog, each with its element when it is an
    element Damage substat (the admin panel shows those only for the elements of the copy)."""
    by_key = {identification_key(stat.name, stat.unit): stat for stat in item.stats}
    return [(by_key[found.key], damage_element(found.key)) for found in IDENTIFICATIONS if found.key in by_key]


# ------------------------------------------------------------------ Layout


def _space(px: int) -> str:
    """Characters of the `space` font: U+D0000 + n moves by n pixels (negative too)."""
    text = ""
    while px:
        step = max(-1000, min(1000, px))
        text += chr(0xD0000 + step)
        px -= step
    return text


def _round(x: float) -> int:
    return math.floor(x + 0.5)


def _number(value: float) -> str:
    return f"{value:g}"


def t(text: str, color: str | None = None, font: str | None = None) -> Segment:
    segment: Segment = {"text": text}
    if font:
        segment["font"] = font
    if color:
        segment["color"] = color
    return segment


def s(px: float) -> Segment:
    return {"text": _space(_round(px)), "font": F_SPACE}


def line(*segments: Segment) -> Line:
    extra = [segment for segment in segments if "nbt" in segment or segment["text"]]
    return {"text": "", "italic": False, "extra": extra} if extra else {"text": "", "italic": False}


def group(*segments: Segment) -> Line:
    """Component made of segments, for storage (no empty texts)."""
    return {"text": "", "extra": [segment for segment in segments if segment["text"]]}


def dynamic(key: str) -> Segment:
    """Component resolved when the item modifier is applied: reads storage weapons:tmp text.<key>."""
    return {"nbt": f"text.{key}", "storage": STORAGE, "interpret": True}


class DynamicStat(BaseModel):
    """A stat of the pool: its line is built in game, value right-aligned."""

    key: str
    label: Segment
    free: int  # room between the end of the label and the right edge
    color: str
    unit: str
    good: bool
    low: int
    high: int


class Dynamic(BaseModel):
    """Layout data for the texts computed in game (weapons:<id>/texts)."""

    stats: list[DynamicStat]
    filled_frame: Line
    empty_frame: Line
    skills: list["DynamicSkill"] = []  # armour: one per skill point stat (SKILLS order)
    no_secondary: Line = {"text": ""}  # armour: skill line before the player chose the secondary


class DynamicSkill(BaseModel):
    """A skill point line of an armour piece: label, value right-aligned (built in game)."""

    key: str
    label: Segment
    free: int


Dynamic.model_rebuild()


class Tooltip(BaseModel):
    """Layout result: name, tooltip lore, text width and dynamic parts.

    The tooltip lists only the substats that are set, so it has one variant per count:
    variants[n] is the lore of an item with n substats set."""

    name: Line
    variants: list[list[Line]]
    width: int
    dynamic: Dynamic


class Tables(BaseModel):
    """Components shared by every weapon, stored in weapons:db by weapons:load.

    Groups have a net advance of 0 so they can be stacked inside a frame."""

    enchantments: dict[str, dict[str, Any]]  # id → name, label, group (icon + label)
    empty_enchantment: Line
    enchant_levels: list[Line]  # [0] empty slot, [n] level n centered under the frame
    speed_lines: list[Line]  # [tier] speed icon + "Slow (1.5 hits/s)"
    damage_parts: dict[str, Line]  # element → icon (+ space up to the value)
    damage_gap: Segment  # between two elements of the damage line
    element_pills: list[Line]  # [mask] pill under the name with the icons of DAMAGE_TYPES in mask (uncoloured)


class Layout:
    def __init__(self, metrics: FontMetrics, vanilla: Vanilla):
        self.m = metrics
        self.vanilla = vanilla

    def width(self, segments: list[Segment]) -> int:
        """Width of the static parts (dynamic segments do not count)."""
        return sum(self.m.width(seg["text"], seg.get("font", F_DEFAULT)) for seg in segments if "text" in seg)

    def align_right(self, W: int, left: list[Segment], right: list[Segment]) -> Line:
        return line(*left, s(W - self.width(left) - self.width(right)), *right)

    def centered(self, W: int, *segments: Segment) -> Line:
        return line(s((W - self.width(list(segments))) / 2), *segments)

    def banner(self, text: str, color: str) -> Segment:
        """Uppercase text inside the banner/box frame (a space is a solid stroke)."""
        glyphs = [chr(0xE060)]
        for c in text.upper():
            if "A" <= c <= "P":
                glyphs.append(chr(0xE030 + ord(c) - ord("A")))
            elif "Q" <= c <= "Z":
                glyphs.append(chr(0xE040 + ord(c) - ord("Q")))
            elif c.isdigit():
                glyphs.append(chr(0xE050 + int(c)))
            elif c == " ":
                glyphs.append(chr(0xE061))
            else:
                raise ErrorMessage(f"Character not available in banners: {c!r} in {text!r}")
        glyphs.append(chr(0xE062))
        return t(_space(-1).join(glyphs), color, F_BOX)

    def wrap(self, words: list[str], width: int, first: int = 0, font: str = F_DEFAULT) -> list[str]:
        """Split the text into lines that fit `width` (the first one starts at `first`)."""
        lines: list[str] = []
        current = ""
        available = width - first
        for word in words:
            attempt = f"{current} {word}" if current else word
            if current and self.m.width(attempt, font) > available:
                lines.append(current)
                current = word
                available = width
            else:
                current = attempt
        lines.append(current)
        return lines

    # --- shared components

    def zero_width(self, *parts: tuple[float, Segment]) -> Line:
        """Segments placed at x offsets from the current position, then back to it."""
        segments: list[Segment] = []
        x = 0
        for offset, segment in parts:
            segments += [s(offset - x), segment]
            x = offset + self.width([segment])
        segments.append(s(-x))
        return group(*segments)

    def tables(self) -> Tables:
        vanilla = self.vanilla

        def centered_at_frame(segment: Segment) -> tuple[float, Segment]:
            """x offset that centers the glyphs of `segment` on the diamond (advance = pixels + 1)."""
            return _round(FRAME_CENTER - (self.width([segment]) - 1) / 2), segment

        enchantments = {}
        for enchantment in vanilla.enchantments:
            label = t(vanilla.enchantment_label(enchantment), "white", F_ENCHANT_LABEL)
            icon = t(vanilla.enchantment_icon(enchantment), "white", F_ENCHANT_ICON)
            enchantments[enchantment] = {
                "name": vanilla.enchantment_name(enchantment),
                "group": self.zero_width(centered_at_frame(label), (ENCHANT_ICON_X, icon)),
            }
        levels = [self.zero_width(centered_at_frame(t(chr(EMPTY_ICON), "white", F_REQ_ICON)))]
        for roman in ROMAN[1:]:
            levels.append(self.zero_width(centered_at_frame(t(roman, C_GREEN, F_TEXT))))

        return Tables(
            enchantments=enchantments,
            empty_enchantment=self.zero_width(centered_at_frame(t(EMPTY_LABEL, "white", F_ENCHANT_LABEL))),
            enchant_levels=levels,
            speed_lines=[self.speed_line(tier) for tier in range(len(SPEED_TIERS))],
            damage_parts={element: group(*self.damage_icon(element)) for element in DAMAGE_TYPES},
            damage_gap=s(AFTER_DAMAGE),
            element_pills=[self.element_pill(mask) for mask in range(2 ** len(DAMAGE_TYPES))],
        )

    # --- tooltip

    def tooltip(self, weapon: "Weapon | Armour") -> Tooltip:
        try:
            return self._tooltip(weapon)
        except MissingGlyph as exc:
            raise ErrorMessage(f"Error in {weapon.kind} {weapon.name!r}: {exc}") from None

    def _tooltip(self, weapon: "Weapon | Armour") -> Tooltip:
        palette = TIERS[weapon.tier]
        light = palette["light"]

        # Text width: the widest of the lines with right-aligned or long elements.
        # For stats the widest possible value counts (every roll).
        armour = isinstance(weapon, Armour)
        if armour:
            class_lines = [("Archetype", weapon.archetype.capitalize())]
        else:
            class_lines = []
        W = weapon.min_width
        for stat in weapon.stats:
            W = max(W, self.m.width(stat.name, F_TEXT) + MIN_GAP + self.widest_value(weapon, stat))
        for label, value in class_lines:
            W = max(W, 13 + self.m.width(label, F_TEXT) + MIN_GAP + self.m.width(value, F_TEXT))
        if armour:
            # Health, then the three skill point lines (built in game: secondary and tertiary
            # depend on the copy)
            health = self.health_line(weapon.health)
            widest_points = max(self.m.width(f"+{n}", F_TEXT) for n in range(SKILL_CAP + 1))
            W = max(W, ICON_X + self.width(health["extra"]))
            for skill in SKILLS:
                W = max(W, ICON_X + self.m.width(skill.capitalize(), F_TEXT) + MIN_GAP + widest_points)
            info = [line(s(ICON_X), *health["extra"])] + [line(s(ICON_X), dynamic(f"skill_{i}")) for i in range(3)]
        else:
            info = self.info()
            # info lines are dynamic: the widest speed, and the damage line as defined
            for tier in range(len(SPEED_TIERS)):
                W = max(W, ICON_X + self.width(self.speed_line(tier)["extra"]))
            W = max(W, ICON_X + self.width(self.damage_line(weapon.damage_ranges)))
        name = self.name_line(weapon)
        dynamic_parts = Dynamic(
            stats=[
                DynamicStat(
                    key=stat.key, label=t(stat.name, "white", F_TEXT), free=W - self.m.width(stat.name, F_TEXT),
                    color=C_GREEN if stat.good else C_RED, unit=stat.unit, good=stat.good,
                    low=stat.bounds[0], high=stat.bounds[1],
                )
                for stat in weapon.stats
            ],
            filled_frame=group(t(chr(palette["frame"]), "white", F_REQ_FRAME), s(-self.m.advance(F_REQ_FRAME, chr(palette["frame"])))),
            empty_frame=group(t(chr(EMPTY_FRAME), "white", F_REQ_FRAME), s(-self.m.advance(F_REQ_FRAME, chr(EMPTY_FRAME)))),
        )
        if armour:
            dynamic_parts.skills = [
                DynamicSkill(key=skill, label=t(skill.capitalize(), "white", F_TEXT), free=W - ICON_X - self.m.width(skill.capitalize(), F_TEXT))
                for skill in SKILLS
            ]
            dynamic_parts.no_secondary = group(t("Secondary: not chosen", C_ZERO, F_TEXT))
        header = self.header(weapon)
        divider = t(chr(0xE000), light, "minecraft:tooltip/divider")

        # --- enchantments, class, substats (see variants below), major ID
        page1_top = [*header, *info, self.pad_to(W, self.centered(W, divider)), line(), *self.enchantment_rows(W), line()]
        check = t(chr(CHECK_ICON), "white", F_REQ_ICON)
        for label, value in class_lines:
            page1_top.append(self.align_right(W, [s(3), check, s(1), t(label, "white", F_TEXT)], [t(value, C_GRAY, F_TEXT)]))
        page1_bottom = []
        if weapon.major_id:
            symbol = [s(2), t(chr(0xE000), light, "minecraft:tooltip/identification/major"), s(1)]
            title = t(f"{weapon.major_id.name}:", light)
            first = self.width([*symbol, title]) + self.m.width(" ")
            rows = self.wrap(weapon.major_id.text.split(), W, first)
            page1_bottom += [line(), line(*symbol, title, t(f" {rows[0]}", C_DESCRIPTION))]
            page1_bottom += [line(t(row, C_DESCRIPTION)) for row in rows[1:]]

        # --- description: lore and drop info, centered, at the bottom (nothing without lore)
        description: list[Line] = []
        if weapon.lore:
            description.append(line())
            description += [self.centered(W, t(row, C_GRAY, F_TEXT)) for row in self.wrap(weapon.lore.split(), W, font=F_TEXT)]
            description.append(self.centered(W, divider))
            if weapon.drop:
                drop = weapon.drop
                description.append(self.centered(W, t("This item can be dropped from", C_GRAY, F_TEXT)))
                description.append(self.centered(W, t(f"{drop.source} from", C_GRAY, F_TEXT)))
                description.append(self.centered(W, t("level ", C_GRAY, F_TEXT), t(str(drop.min_level), "white", F_TEXT),
                                                 t(" to ", C_GRAY, F_TEXT), t(str(drop.max_level), "white", F_TEXT)))

        variants = []
        for count in range(weapon.substat_slots + 1):
            substats = []
            if weapon.substat_slots:
                substats.append(self.centered(W, divider))
                if count:
                    substats += [line(dynamic(f"stat_lines[{i}]")) for i in range(count)]
                else:
                    substats.append(line({**t("No sub effects", C_DESCRIPTION, F_DEFAULT), "italic": True}))
            variants.append([*page1_top, *substats, *page1_bottom, *description])
        return Tooltip(name=name, variants=variants, width=W, dynamic=dynamic_parts)

    def widest_value(self, weapon: "_Item", stat: Stat) -> int:
        low, high = stat.bounds
        widest = 0
        for value in range(low, high + 1):
            widest = max(widest, self.m.width(value_string(value, stat.unit), F_TEXT))
        return widest

    def enchantment_rows(self, W: int) -> list[Line]:
        """Frames (each with its icon and label on top) and the levels under them."""
        margin = (W - (SLOT_STEP * (ENCHANT_SLOTS - 1) + SLOT_SIDE)) / 2
        frames: list[Segment] = [s(margin)]
        levels: list[Segment] = [s(margin)]
        for i in range(ENCHANT_SLOTS):
            if i:
                frames.append(s(SLOT_STEP))
                levels.append(s(SLOT_STEP))
            frames += [dynamic(f"frame_{i}"), dynamic(f"enchantment_{i}")]
            levels.append(dynamic(f"level_{i}"))
        return [line(*frames), line(), line(*levels)]

    def emblem_frame(self, weapon: "_Item") -> str:
        """Frame character (U+F0xx variants, made to sit on the name line) of F_EMBLEM_FRAME:
        the frame level is the tier (0 Cinis ... 5 Apex)."""
        level = list(TIERS).index(weapon.tier)
        return chr(0xF000 + level * 16 + weapon.emblem_shape)

    def name_line(self, weapon: "_Item") -> Line:
        """Emblem + name. The emblem is the frame with the type icon on top or,
        for weapons with a model, one glyph with frame and weapon (landryl/item_icon.py)."""
        palette = TIERS[weapon.tier]
        if weapon.model:
            font = emblem_font(weapon.id)
            emblem = [t(EMBLEM_ICON, "white", font)]
            after = EMBLEM_X + self.m.advance(font, EMBLEM_ICON)
        else:
            frame = self.emblem_frame(weapon)
            sprite = ARMOUR_SLOTS[weapon.slot]["sprite"] if isinstance(weapon, Armour) else CATEGORIES[weapon.category]["sprite"]
            icon = chr(0xF000 + sprite)
            emblem = [t(frame, "white", F_EMBLEM_FRAME), s(-49), t(icon, "white", "minecraft:tooltip/emblem/sprite")]
            after = EMBLEM_X + self.m.advance(F_EMBLEM_FRAME, frame) - 49
            after += self.m.advance("minecraft:tooltip/emblem/sprite", icon)
        return line(s(EMBLEM_X), *emblem, s(NAME_X - after), t(weapon.name, palette["main"]))

    def element_icon(self, element: str) -> Segment:
        char, font = ELEMENT_GLYPHS[element]
        return t(char, "white", font)

    def element_pill(self, mask: int) -> Line:
        """Pill with the icons of the damage types in `mask` (bit i = DAMAGE_TYPES[i]); the pill
        colour is the tier's, set by weapons:<id>/texts. Empty for no element."""
        icons = [self.element_icon(element) for i, element in enumerate(DAMAGE_TYPES) if mask >> i & 1]
        if not icons:
            return {"text": ""}
        middle = math.ceil(self.width(icons) / 4)
        pill = _space(-1).join(chr(c) for c in [0xE060, *[0xE061] * middle, 0xE062])
        pill_width = self.m.width(pill, "minecraft:banner/pill")
        return group(t(pill, None, "minecraft:banner/pill"), s(-(pill_width - 2)), *icons)

    def header(self, weapon: "_Item") -> list[Line]:
        """Tier and category (or armour slot) banners, element pill (weapons: the elements of the
        copy's base damage, built in game by weapons:text/info) and an empty line under the emblem."""
        palette = TIERS[weapon.tier]
        kind = weapon.slot if isinstance(weapon, Armour) else weapon.category
        rows = [line(s(NAME_X), self.banner(weapon.tier, palette["main"]), t(" ", "white"), self.banner(kind, palette["light"]))]
        rows.append(line(s(NAME_X), dynamic("elements")))
        rows.append(line())
        return rows

    def attribute_icon(self, code: int) -> list[Segment]:
        """Icon of tooltip/attribute/sprite, then space up to TEXT_X."""
        symbol = chr(code)
        return [t(symbol, "white", F_ATTRIBUTE), s(TEXT_X - ICON_X - self.m.advance(F_ATTRIBUTE, symbol))]

    def damage_icon(self, element: str) -> list[Segment]:
        """Icon of a damage type, then space up to TEXT_X."""
        icon = self.element_icon(element)
        return [icon, s(TEXT_X - ICON_X - self.width([icon]))]

    def health_line(self, health: int) -> Line:
        return group(*self.attribute_icon(HEART_ICON), t("Health ", C_GRAY, F_TEXT), t(f"+{health}", C_WHITE, F_TEXT))

    def speed_line(self, tier: int) -> Line:
        name = SPEED_TIERS[tier][0]
        return group(*self.attribute_icon(SPEED_ICON), t(name, C_GRAY, F_TEXT), t(f" ({hits_label(tier)} hits/s)", C_DARK, F_TEXT))

    def damage_line(self, ranges: dict[str, tuple[int, int]]) -> list[Segment]:
        """Segments of the damage line: icon and "min-max" of each damage type, in DAMAGE_TYPES order."""
        segments: list[Segment] = []
        for element in DAMAGE_TYPES:
            if element in ranges:
                if segments:
                    segments.append(s(AFTER_DAMAGE))
                low, high = ranges[element]
                segments += [*self.damage_icon(element), t(f"{low}-{high}", C_GRAY, F_TEXT)]
        return segments

    def info(self) -> list[Line]:
        """DPS, attack speed and damage: computed in game from the copy (weapons:text/info),
        since speed and base damage can change (admin panel)."""
        return [line(dynamic("dps")), line(s(ICON_X), dynamic("speed")), line(s(ICON_X), dynamic("damage"))]

    def pad_to(self, W: int, row: Line) -> Line:
        """Trailing space up to W, so the tooltip keeps the same width in every variant."""
        segments = row.get("extra", [])
        return line(*segments, s(W - self.width(segments)))


# ------------------------------------------------------------------ Item components


def new_instance(weapon: "Weapon | Armour") -> dict[str, Any]:
    """Instance of a freshly given item: every slot empty (Apex: its fixed substats); give
    assigns the uid and, on armour, rolls the tertiary skill (instance.skills)."""
    instance: dict[str, Any] = {
        "id": weapon.id,
        "enchantments": [{} for _ in range(ENCHANT_SLOTS)],
        "stats": [{"key": stat.key, "roll": stat.bounds[0]} for stat in weapon.stats] if weapon.fixed else [{} for _ in range(weapon.substat_slots)],
    }
    if isinstance(weapon, Armour):
        instance["skills"] = {}
        instance["element"] = {element: True for element in weapon.element}
    else:
        instance["speed_tier"] = weapon.speed_tier
        instance["damage"] = {element: {"min": low, "max": high} for element, (low, high) in weapon.damage_ranges.items()}
    return instance


def save_modifier() -> dict[str, Any]:
    """Item modifier that writes storage weapons:tmp instance into custom_data.weapon."""
    return {
        "function": "minecraft:copy_custom_data",
        "source": {"type": "minecraft:storage", "source": STORAGE},
        "ops": [{"source": "instance", "target": "weapon", "op": "replace"}],
    }


def uid_modifier() -> dict[str, Any]:
    """Item modifier that writes storage weapons:tmp uid into custom_data.weapon.uid."""
    return {
        "function": "minecraft:copy_custom_data",
        "source": {"type": "minecraft:storage", "source": STORAGE},
        "ops": [{"source": "uid", "target": "weapon.uid", "op": "replace"}],
    }


def style_components(weapon: "Weapon | Armour") -> dict[str, Any]:
    """The static item components (item model, tooltip style, colour, attributes, the
    enchantment of the pushes): in the loot table, and in the item modifier weapons:<id>/style
    (a copy that changes tier, a copy made before the weapon had one of them). Every weapon has
    an item model of the pack, also without model=...: its definition hides it in the hand
    during an attack (landryl/assets.py)."""
    style = TIERS[weapon.tier]["style"] + ("_shiny" if weapon.shiny else "")
    components: dict[str, Any] = {}
    if weapon.model or not isinstance(weapon, Armour):
        components["minecraft:item_model"] = item_model(weapon.id)
    components["minecraft:unbreakable"] = {}
    hidden = ["minecraft:attribute_modifiers", "minecraft:unbreakable"]
    if not isinstance(weapon, Armour):
        # left click casts the first ability (weapons:ability/key/left): a piercing weapon sends
        # every left click to the server as a stab, which runs the post_piercing_attack effect of
        # the enchantment weapons:motion; with no attack range the stab hits nothing, and no
        # block is broken with it. The attack is the right click (weapons:combat/attack)
        components["minecraft:attribute_modifiers"] = [{"type": "minecraft:attack_damage", "id": "weapons:no_left_click", "amount": -1,
                                                        "operation": "add_multiplied_total", "slot": "mainhand"}]
        components["minecraft:piercing_weapon"] = {"deals_knockback": False, "dismounts": False}
        components["minecraft:attack_range"] = {"min_reach": 0.0, "max_reach": 0.0, "min_creative_reach": 0.0, "max_creative_reach": 0.0, "hitbox_margin": 0.0}
        # the pushes the abilities give the player come from an enchantment of the held weapon
        # (weapons:ability/launch, landryl/abilities.py): not shown, no glint
        components["minecraft:enchantments"] = {MOTION_ENCHANTMENT: 1}
        components["minecraft:enchantment_glint_override"] = False
        hidden.append("minecraft:enchantments")
    if isinstance(weapon, Armour):
        # no vanilla armour points; the enchantments of the slots are real (written by
        # weapons:instance/save) but shown by the tooltip of the pack
        components["minecraft:attribute_modifiers"] = []
        components["minecraft:enchantment_glint_override"] = False
        hidden += ["minecraft:enchantments", "minecraft:dyed_color"]
        if not weapon.model and weapon.item.removeprefix("minecraft:").startswith("leather_"):
            components["minecraft:dyed_color"] = int(TIERS[weapon.tier]["main"][1:], 16)
    components["minecraft:tooltip_display"] = {"hidden_components": hidden}
    components["minecraft:tooltip_style"] = f"minecraft:{style}"
    return components


def loot_table(weapon: "Weapon | Armour") -> dict[str, Any]:
    """Loot table of the give: static components, then the instance (save) and the tooltip."""
    components = style_components(weapon)
    item = weapon.item if ":" in weapon.item else f"minecraft:{weapon.item}"
    functions = [
        {"function": "minecraft:set_components", "components": components},
        {"function": "minecraft:reference", "name": SAVE_MODIFIER},
        {"function": "minecraft:reference", "name": lore_modifier_name(weapon.id, 0)},
    ]
    return {"pools": [{"rolls": 1, "entries": [{"type": "minecraft:item", "name": item, "functions": functions}]}]}


def enchantments_modifier(enchantments: list[str]) -> list[dict[str, Any]]:
    """Armour: the real enchantments of the item = storage weapons:tmp real_enchantments.<id>
    (level; missing or 0 removes it), so vanilla armour enchantments act (Thorns, Depth
    Strider...). Protections are read by weapons:health/hurt instead (Resistance V blocks
    vanilla damage before them)."""
    return [
        {"function": "minecraft:set_enchantments", "add": False, "enchantments": {
            f"minecraft:{enchantment}": {"type": "minecraft:storage", "storage": STORAGE, "path": f"real_enchantments.{enchantment}"}
            for enchantment in enchantments
        }}
    ]


def lore_modifier_name(weapon_id: str, stats: int) -> str:
    """weapons:<id>/lore/<number of substats set> (the tooltip depends on that number)."""
    return f"weapons:{weapon_id}/lore/{stats}"


def lore_modifier(tooltip: Tooltip, stats: int) -> list[dict[str, Any]]:
    """Item modifier of the tooltip for a weapon with `stats` substats set. Apply it after
    weapons:<id>/texts: the dynamic components read storage weapons:tmp text and are resolved
    at that moment (entity this)."""
    return [
        {"function": "minecraft:set_name", "entity": "this", "target": "custom_name", "name": tooltip.name},
        {"function": "minecraft:set_lore", "entity": "this", "lore": tooltip.variants[stats], "mode": "replace_all"},
    ]


# ------------------------------------------------------------------ Values in game
#
# These functions redo in Python what the data pack functions do in game
# (weapons:<id>/compute, weapons:<id>/texts, weapons:text/align_right…): they are used for
# previews and to compute the tooltip width. If you change the algorithm, change both.

SPACE_BITS = (256, 128, 64, 32, 16, 8, 4, 2, 1)


def value_string(value: int, unit: str) -> str:
    return ("+" if value >= 0 else "") + str(value) + unit


def align_right_line(metrics: FontMetrics, string: str, free: int, color: str) -> Line:
    """Space (in powers of 2) + value, so the value ends `free` px after the label."""
    px = free - metrics.width(string, F_TEXT)
    extra: list[Segment] = []
    for bit in SPACE_BITS:
        if px >= bit:
            extra.append({"text": chr(0xD0000 + bit), "font": F_SPACE})
            px -= bit
    extra.append({"text": string, "font": F_TEXT, "color": color})
    return {"text": "", "extra": extra}


def skill_points(armour: "Armour", instance: dict[str, Any]) -> list[tuple[str, int] | None]:
    """The three skill point lines of an armour copy, as weapons:<id>/texts builds them:
    primary, secondary (None until chosen), tertiary."""
    if armour.fixed:
        return list(armour.skill_lines)
    primary, secondary, _, _ = TIERS[armour.tier]["skills"]
    skills = instance.get("skills", {})
    lines: list[tuple[str, int] | None] = [(armour.primary, primary)]
    lines.append((skills["secondary"], secondary) if skills.get("secondary") else None)
    lines.append((skills["tertiary"], skills["tertiary_points"]) if skills.get("tertiary") else None)
    return lines


def instance_texts(metrics: FontMetrics, weapon: "Weapon | Armour", tooltip: Tooltip, tables: Tables, instance: dict[str, Any]) -> dict[str, Any]:
    """Content of storage weapons:tmp text for this instance."""
    parts = tooltip.dynamic
    text: dict[str, Any] = {}

    for i, slot in enumerate(instance["enchantments"]):
        text[f"frame_{i}"] = parts.filled_frame if slot else parts.empty_frame
        text[f"enchantment_{i}"] = tables.enchantments[slot["id"]]["group"] if slot else tables.empty_enchantment
        text[f"level_{i}"] = tables.enchant_levels[slot["level"] if slot else 0]

    stats = {stat.key: stat for stat in parts.stats}
    identifications = weapon.identifications
    ids: dict[str, int] = {}  # effective sub effects, for the DPS
    text["stat_lines"] = []
    for slot in instance["stats"]:
        if not slot:
            continue
        stat = stats[slot["key"]]
        value = slot["roll"]
        ids[identifications[slot["key"]]] = ids.get(identifications[slot["key"]], 0) + value  # repeated substats add up
        row = align_right_line(metrics, value_string(value, stat.unit), stat.free, stat.color)
        row["extra"].insert(0, stat.label)
        text["stat_lines"].append(row)

    if isinstance(weapon, Armour):
        skills = {skill.key: skill for skill in parts.skills}
        for i, entry in enumerate(skill_points(weapon, instance)):
            if entry is None:
                text[f"skill_{i}"] = parts.no_secondary
                continue
            skill = skills[entry[0]]
            row = align_right_line(metrics, f"+{entry[1]}", skill.free, C_GREEN)
            row["extra"].insert(0, skill.label)
            text[f"skill_{i}"] = row
        elements = instance.get("element", {element: True for element in weapon.element})
        mask = sum(1 << i for i, element in enumerate(DAMAGE_TYPES) if element in elements)
        text["elements"] = pill_of(weapon, tables.element_pills[mask])
        return text

    # info lines, as weapons:text/info builds them
    ranges = {element: (value["min"], value["max"]) for element, value in instance["damage"].items()}
    tier = instance["speed_tier"]
    sharp = sum(slot["level"] for slot in instance["enchantments"] if slot and slot["id"] in ("sharpness", "power"))
    text["dps"] = dps_template(weapon)
    text["dps"]["extra"][0]["text"] = str(dps(ids, ranges, sharp, tier))
    text["speed"] = tables.speed_lines[tier]
    damage_extra: list[Any] = []
    for element in DAMAGE_TYPES:
        if element in ranges:
            if damage_extra:
                damage_extra.append(tables.damage_gap)
            low, high = ranges[element]
            damage_extra += [tables.damage_parts[element], t(f"{low}-{high}", C_GRAY, F_TEXT)]
    text["damage"] = {"text": "", "extra": damage_extra}
    mask = sum(1 << i for i, element in enumerate(DAMAGE_TYPES) if element in ranges)
    text["elements"] = pill_of(weapon, tables.element_pills[mask])
    return text


def pill_of(weapon: "_Item", pill: Line) -> Line:
    """Element pill in the weapon's tier colour (preview; in game weapons:<id>/texts)."""
    if not pill.get("extra"):
        return pill
    coloured = {"text": "", "extra": [dict(segment) for segment in pill["extra"]]}
    coloured["extra"][0]["color"] = TIERS[weapon.tier]["pill"]
    return coloured


def dps_template(weapon: "_Item") -> Line:
    """DPS line with an empty number (filled by weapons:text/info), in the tier colour."""
    return {"text": "", "extra": [t("", TIERS[weapon.tier]["light"], F_BIG), s(1), t("DPS", C_WHITE, F_TEXT)]}


def sample_instance(weapon: "Weapon | Armour", vanilla: Vanilla) -> dict[str, Any]:
    """Instance with a few slots filled (stats at the middle of their range), for previews."""
    instance = new_instance(weapon)
    if isinstance(weapon, Armour) and not weapon.fixed:
        others = [skill for skill in SKILLS if skill != weapon.primary]
        low, high = TIERS[weapon.tier]["skills"][2:]
        instance["skills"] = {"secondary": others[0], "tertiary": others[1], "tertiary_points": (low + high) // 2}
    samples = [("sharpness", 5), ("fire_aspect", 2), None, ("unbreaking", 3), ("mending", 1)]
    for i, sample in enumerate(samples):
        if sample:
            instance["enchantments"][i] = {"id": sample[0], "level": sample[1]}
    for i, stat in enumerate(weapon.stats[: weapon.substat_slots]):
        if i != 1:  # leave one slot empty
            instance["stats"][i] = {"key": stat.key, "roll": sum(stat.bounds) // 2}
    return instance


def value_characters(weapons: list["_Item"]) -> set[str]:
    """Characters that can appear in dynamic values (to measure them in game)."""
    characters = set("0123456789+-/")
    for weapon in weapons:
        for stat in weapon.stats:
            characters |= set(stat.unit)
    return characters


# ------------------------------------------------------------------ Data for the game


def _int_if_possible(value: float) -> int | float:
    return int(value) if float(value).is_integer() else value


def model_data(weapon: "Weapon | Armour", tier_ids: dict[str, str] | None = None) -> dict[str, Any]:
    """Item model for storage weapons:db (same for every copy).

    Integers where possible (they go into scoreboards with `execute store`); values with
    decimals become NBT doubles. Stats are indexed by key (name in snake_case):
    "Max Mana" → max_mana. The values of a single copy live in the item (custom_data.weapon).
    """
    stats: dict[str, Any] = {}
    identifications = weapon.identifications
    for stat in weapon.stats:
        low, high = stat.bounds
        stats[stat.key] = {"name": stat.name, "id": identifications[stat.key], "min": low, "max": high, "unit": stat.unit, "good": stat.good}
        limit = roll_limit(identifications[stat.key])
        if limit:
            stats[stat.key]["limit"] = limit

    data: dict[str, Any] = {
        "kind": weapon.kind,
        "id": weapon.id,
        "name": weapon.name,
        "tier": weapon.tier,
        "fixed": weapon.fixed,
        # the item id of each tier of this definition (weapons:tier/set); none for Apex
        "tiers": tier_ids or {},
        "stats": stats,
        "stat_slots": weapon.substat_slots,
    }
    if isinstance(weapon, Armour):
        data["slot"] = weapon.slot
        data["archetype"] = weapon.archetype
        data["health"] = weapon.health
        data["element"] = {element: True for element in weapon.element}
        data["skills"] = {"primary": weapon.primary}
        if weapon.fixed:
            data["skills"]["fixed"] = {stat: points for stat, points in weapon.skill_lines}
        else:
            primary, secondary, low, high = TIERS[weapon.tier]["skills"]
            data["skills"].update({"primary_points": primary, "secondary_points": secondary, "tertiary_min": low, "tertiary_max": high})
    else:
        data["category"] = weapon.category
        data["speed"] = weapon.speed
        data["speed_tier"] = weapon.speed_tier
        if not weapon.fixed:
            # the category's damage per hit at this tier, for every attack speed (weapons:tier/damage)
            data["curve"] = []
            for speed_index in range(len(SPEED_TIERS)):
                low, high = category_damage(weapon.category, weapon.tier, SPEED_TIERS[speed_index][0])
                data["curve"].append({"min": low, "max": high})
        data["damage"] = {}
        for element, damage_range in weapon.damage.items():
            low, high = damage_range.split("-")
            data["damage"][element] = {"min": int(low), "max": int(high)}
    if weapon.major_id:
        data["major_id"] = {"key": _key(weapon.major_id.name), "name": weapon.major_id.name}
    if weapon.drop:
        data["drop"] = {"source": weapon.drop.source, "min_level": weapon.drop.min_level, "max_level": weapon.drop.max_level}
    return data
