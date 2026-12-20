"""Catalog of the sub effects (substats), the same list as docs/sub-effects/current-catalog.md.

Each one has a key (in camelCase; this pack's own additions are marked in the docs), the
label shown in the tooltip and its unit. A substat of a weapon pool, `(label, min, max)`, is
recognised by label + unit.

Damage types (base damage of a weapon): the five base elements, Light, Darkness and
Elemental. There is no Neutral damage. A weapon with all five base elements deals Elemental
damage instead (their ranges added up); Light, Darkness and Elemental are each alone on a
weapon. Elemental has no sub effects of its own: it takes the buffs of all five base elements.

Roll rules of a piece: at most one element Damage % substat (any of the seven elements), at
most one raw Damage substat per element; every other substat can repeat.
"""

from dataclasses import dataclass

__all__ = [
    "BASE_ELEMENTS", "ELEMENTS", "DAMAGE_TYPES", "SOLE_TYPES", "WHEEL", "SKILLS", "IDENTIFICATIONS", "WAITING",
    "Identification", "identification_key", "damage_rule_error", "roll_limit", "damage_element",
]

BASE_ELEMENTS = ["earth", "thunder", "water", "fire", "air"]
ELEMENTS = [*BASE_ELEMENTS, "light", "darkness"]  # elements with their own sub effects
DAMAGE_TYPES = [*ELEMENTS, "elemental"]  # base damage of a weapon, in tooltip order
SOLE_TYPES = ["light", "darkness", "elemental"]  # each one alone on a weapon
# element wheel: each base element beats the next one (Earth beats Water, ..., Thunder beats Earth)
WHEEL = {"earth": "water", "water": "fire", "fire": "air", "air": "thunder", "thunder": "earth"}
SKILLS = ["strength", "dexterity", "intelligence", "defence", "agility"]  # armour skill points


@dataclass(frozen=True)
class Identification:
    key: str
    label: str
    unit: str  # "%", "" (raw), "/3s", "/5s" or " tier"


def _title(word: str) -> str:
    return word[0].upper() + word[1:]


def _catalog() -> list[Identification]:
    rows: list[Identification] = []

    def add(key: str, label: str, unit: str):
        rows.append(Identification(key, label, unit))

    for element in ELEMENTS:
        add(f"{element}Damage", f"{_title(element)} Damage", "%")
        add(f"raw{_title(element)}Damage", f"{_title(element)} Damage", "")

    add("rawAttackSpeed", "Attack Speed", " tier")
    add("criticalRate", "Critical Rate", "%")
    add("criticalDamageBonus", "Critical Damage Bonus", "%")

    add("spellCost", "Spell Cost", "%")
    add("spellCooldown", "Spell Cooldown", "%")
    add("spellDuration", "Spell Duration", "%")
    add("spellRange", "Spell Range", "%")
    add("spellEfficiency", "Spell Efficiency", "%")
    add("spellHoming", "Spell Homing", "%")
    add("rawMaxMana", "Max Mana", "")
    add("manaSteal", "Mana Steal", "/3s")
    add("manaRegen", "Mana Regen", "/5s")

    for element in ELEMENTS:  # against enemy hits of that element (Fire Protection: fire and lava)
        add(f"{element}Defence", f"{_title(element)} Defence", "%")
    add("rawHealth", "Health", "")
    add("healthRegen", "Health Regen", "%")
    add("healthRegenRaw", "Health Regen Raw", "")
    add("lifeSteal", "Life Steal", "/3s")
    add("healingEfficiency", "Healing Efficiency", "%")
    return rows


IDENTIFICATIONS = _catalog()


def damage_element(key: str) -> str | None:
    """The element of an element Damage sub effect, % or raw (`fireDamage`, `rawFireDamage`);
    None for every other sub effect."""
    for element in ELEMENTS:
        if key in (f"{element}Damage", f"raw{_title(element)}Damage"):
            return element
    return None


_BY_LABEL: dict[tuple[str, str], str] = {(i.label.lower(), i.unit): i.key for i in IDENTIFICATIONS}
# Sub effects nothing in the pack reads yet. Take a key out when something starts reading it.
# Empty since mana: Spell Cost (weapons:ability/mana/cost), Max Mana (weapons:player/passives),
# Mana Steal and Mana Regen (weapons:ability/mana/steal, mana/regen) were the last to wait.
# Also read: Spell Cooldown (weapons:ability/cooldown/start), Spell Range (weapons:ability/range),
# Spell Duration (weapons:ability/duration/life), Spell Homing (weapons:ability/homing), Spell
# Efficiency (weapons:ability/efficiency), Life Steal (weapons:combat/hit), Health Regen and
# Health Regen Raw (weapons:health/regen).
WAITING: set[str] = set()
assert WAITING <= {i.key for i in IDENTIFICATIONS}, sorted(WAITING - {i.key for i in IDENTIFICATIONS})

# Sub effects of the list this catalog started from that are left out, and why
_REMOVED = {
    "main attack damage": "the Sharpness/Power enchantment does it",
    "damage from mobs": "the Protection enchantment does it",
    "thorns": "the Thorns enchantment does it",
    "knockback": "the Knockback/Punch enchantments do it",
    "loot bonus": "the Looting enchantment does it",
    "gather speed": "the Efficiency enchantment does it",
    "damage": "generic damage would take slots from the element substats",
    "spell damage": "spells use the element Damage substats",
    "main attack range": "Main Attack Range is removed",
    "strength": "skill points are armour stats, not weapon substats",
    "dexterity": "skill points are armour stats, not weapon substats",
    "intelligence": "skill points are armour stats, not weapon substats",
    "defence": "skill points are armour stats, not weapon substats",
    "agility": "skill points are armour stats, not weapon substats",
    "walk speed": "mobility substats are removed",
    "sprint": "mobility substats are removed",
    "sprint regen": "mobility substats are removed",
    "jump height": "mobility substats are removed",
    "poison": "it is a potion effect: no longer a sub effect, and kept out of the skill trees",
    "slow enemy": "it is a potion effect: no longer a sub effect, and kept out of the skill trees",
    "weaken enemy": "it is a potion effect: no longer a sub effect, and kept out of the skill trees",
    "stealing": "it will be an Apex passive or a skill tree node",
    "reflection": "it will be an Apex passive or a skill tree node",
    "exploding": "it will be an Apex passive or a skill tree node",
    "combat experience": "XP and loot substats are removed",
    "loot quality": "XP and loot substats are removed",
    "gathering experience": "XP and loot substats are removed",
    "leveled xp bonus": "XP and loot substats are removed",
    "leveled loot bonus": "XP and loot substats are removed",
    "gather xp bonus": "XP and loot substats are removed",
    "elemental defence": "Elemental takes the buffs of the five base elements",
}


def _removed_reason(name: str) -> str | None:
    if name in _REMOVED:
        return _REMOVED[name]
    if name.startswith("neutral "):
        return "there is no Neutral damage"
    if name.startswith("elemental "):
        return "Elemental takes the buffs of the five base elements"
    if name.endswith(" spell damage"):
        return _REMOVED["spell damage"]
    if name.endswith(" main attack damage"):
        return "Main Attack Damage substats are removed"
    if name.endswith(" cost"):
        return "there is one Spell Cost % for every spell"
    return None


def identification_key(label: str, unit: str) -> str:
    """Key of the sub effect shown as `label` with `unit`."""
    name = label.strip().lower()
    key = _BY_LABEL.get((name, unit))
    if key:
        return key
    units = [repr(u or "no unit") for (lab, u) in _BY_LABEL if lab == name]
    if units:
        raise ValueError(f"{label!r} exists with unit {', '.join(units)}, not {unit or 'no unit'!r}")
    reason = _removed_reason(name)
    if reason:
        raise ValueError(f"{label!r} is not a sub effect: {reason}")
    raise ValueError(f"{label!r} is not a sub effect (see docs/sub-effects/current-catalog.md)")


def roll_limit(key: str) -> str | None:
    """Roll rule of a sub effect on one piece: "element" (one element Damage % per piece, of
    any element), "raw" (one per element: this sub effect once), None (repeats freely)."""
    for element in ELEMENTS:
        if key == f"{element}Damage":
            return "element"
        if key == f"raw{_title(element)}Damage":
            return "raw"
    return None


def damage_rule_error(types: set[str]) -> str | None:
    """Why a set of damage types can't be on one weapon (None when it can). All five base
    elements are allowed here: they become Elemental (see the module docstring)."""
    sole = [damage_type for damage_type in SOLE_TYPES if damage_type in types]
    if len(sole) > 1 or (sole and len(types) > 1):
        return "Light, Darkness and Elemental can't be together or with other elements"
    return None
