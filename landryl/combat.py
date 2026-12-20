"""Numbers of the combat system (weapons:combat/*). Damage math is done in game with
scoreboards in thousandths: a bonus of +9.5% is 95, the base multiplier is 1000.

Main attack damage of one damage type (docs/combat/README.md):
    (base (rolled between min and max) + raw <Element> Damage)
    × (1 + <Element> Damage% + Sharpness/Power)
    × critical hit (×1.5 + Critical Damage Bonus, chance = Critical Rate, at most 85%)
    × type multiplier (per piece of that type worn, weapon included: Elemental +2%, Light +3%,
      Darkness +4%)
Elemental takes the raw and % of the five base elements together. Sharpness and Power count on
the main attack only. Any other hit (an ability, an ultimate, what they leave in the world, a
hit of a node) is a share of the weapon's damage per second: the hit × ability_pace() of the
weapon's attack speed, without Sharpness and Power.
Then, at the hit, the element wheel: each base element part of the hit gets +2% per piece
holding that element against an enemy of the element it beats (entity tag
weapons.element.<element>; untagged enemies are neutral).
DPS in the tooltip: the expected damage of one hit (average base, critical hit weighted by its
chance, neutral target, the weapon alone) × hits per second of the attack speed (with the Attack Speed sub
effect), rounded down.
"""

from .identifications import BASE_ELEMENTS, DAMAGE_TYPES, ELEMENTS, IDENTIFICATIONS, WHEEL

__all__ = [
    "SPEED_TIERS", "DEFAULT_TIER", "speed_tier", "cooldown_ticks", "hits_label", "ATTACKS",
    "TELUM_GRAVITY", "FULL_DRAW_GRAVITY", "LOB_GRAVITY", "PROJECTILE_GRAVITIES", "PROJECTILE_BURSTS",
    "SHARPNESS_PER_LEVEL", "TYPE_BONUS_PER_LEVEL", "FIRE_ASPECT_TICKS_PER_LEVEL", "FLAME_TICKS",
    "KNOCKBACK_PER_LEVEL", "CRIT_BASE", "CRIT_RATE_CAP", "TYPE_BONUS", "WHEEL_BONUS", "WEAPON_PIECES",
    "PROJECTILE_STEP", "PROJECTILE_STEPS", "PROJECTILE_MAX_STEPS", "PROJECTILE_LIFE", "CHEST_DROP", "DUMMY_IDLE_TICKS",
    "PROJECTILE_PARAMS", "PHASE_THICKNESS", "COMBAT_OBJECTIVES", "RIGHT_CLICK_ITEM", "HOLD_TICKS",
    "DAMAGE_INPUTS", "type_elements", "expected_hit", "wheel_bonus", "dps", "PACE_TIER", "ability_pace",
    "PLAYER_MAX_LEVEL", "BASE_HEALTH_FIRST", "BASE_HEALTH_MAX", "base_health", "HEALTH_SCALE", "REDUCTION_CAP", "DARKNESS_TAKEN", "LIGHT_HEAL", "SKILL_CAP",
    "PROTECTION_CAP", "ELEMENT_DEFENCE_CAP", "ELEMENT_DEFENCE_LEAST",
    "SKILL_PASSIVE", "EPF_THOUSANDTHS", "PROTECTIONS", "HIT_CATEGORIES", "HIT_ELEMENTS", "HEALTH_OBJECTIVES", "damage_taken",
    "WEAPON_ENCHANTMENTS", "ARMOUR_GROUPS", "ARMOUR_IDLE", "acting_enchantments", "acting_flags",
    "LIFE_STEAL_EVERY", "HEALTH_REGEN_EVERY", "HOMING_AHEAD", "SPELL_HOMING_MOST",
]

# Attack speeds: name and ticks between two attacks. The hits per second of the seven names
# (0.51, 0.83, 1.5, 2.05, 2.5, 3.1, 4.3) rounded to whole game ticks; tooltip and DPS use the
# real rate 20 / ticks, so they match what the training dummy measures.
SPEED_TIERS = [
    ("Super Slow", 39), ("Very Slow", 24), ("Slow", 13), ("Normal", 10),
    ("Fast", 8), ("Very Fast", 6), ("Super Fast", 5),
]
DEFAULT_TIER = 3  # Normal


def speed_tier(name: str | None) -> int:
    """Index in SPEED_TIERS of a speed name (any case); Normal when not given."""
    if name is None:
        return DEFAULT_TIER
    for index, (tier, _) in enumerate(SPEED_TIERS):
        if tier.lower() == name.strip().lower():
            return index
    raise ValueError(f"unknown attack speed {name!r}: use one of {', '.join(t for t, _ in SPEED_TIERS)}")


def cooldown_ticks() -> list[int]:
    """Ticks between two attacks for each tier."""
    return [ticks for _, ticks in SPEED_TIERS]


def hits_label(tier: int) -> str:
    """Hits per second of a tier for the tooltip: 20 / ticks, two decimals at most (1.54, 2, 3.33)."""
    return f"{20 / SPEED_TIERS[tier][1]:.2f}".rstrip("0").rstrip(".")


# A hit of anything but the main attack (an ability, an ultimate, what they leave in the world,
# a hit of a node) is a share of the weapon's damage per second, not of one hit: 100% of an
# ability is the hit of the weapon × the hits per second of its attack speed / those of
# PACE_TIER. A slow weapon's big hit and a fast weapon's small one cast alike when their DPS is
# the same. The weapon's own attack speed counts, not the Attack Speed sub effect, which stays a
# bonus of the main attack (Decided, and which hits stay the main attack's; PACE_TIER Proposed:
# weapons:combat/pace).
PACE_TIER = DEFAULT_TIER  # Normal: a Normal weapon's abilities deal the % of their text of its hit


def ability_pace(tier: int) -> int:
    """Thousandths of one hit of the weapon that 100% of an ability deals, for a weapon of that
    attack speed tier: PACE_TIER's ticks between attacks / the tier's (Super Slow 256, Normal
    1000, Super Fast 2000)."""
    return SPEED_TIERS[PACE_TIER][1] * 1000 // SPEED_TIERS[tier][1]


def _title(word: str) -> str:
    return word[0].upper() + word[1:]


def type_elements(damage_type: str) -> list[str]:
    """Elements whose sub effects boost a damage type: itself, or the five for Elemental."""
    return BASE_ELEMENTS if damage_type == "elemental" else [damage_type]


# Every weapon attacks with right click (weapons.attack, by category): 1 Focus, a straight magic
# projectile; 2 Telum, a projectile that curves down; 3-6 melee, a hit area in front of the
# player. What an attack does and looks like is a move (landryl/moves.py, weapons:move/*). Left
# click does nothing (the weapon's attack damage is 0).
ATTACKS = {"focus": 1, "telum": 2, "acies": 3, "gladius": 4, "gravis": 5, "hasta": 6}
# degrees of pitch a projectile turns down per tick: an arrow, the arrow of a full draw (Full
# Draw), a lobbed arrow (Lob)
TELUM_GRAVITY = 3
FULL_DRAW_GRAVITY = 1
LOB_GRAVITY = 7
PROJECTILE_GRAVITIES = [FULL_DRAW_GRAVITY, TELUM_GRAVITY, LOB_GRAVITY]
# blocks around the point where a projectile lands in which it deals its damage (Charged Bolt
# and Lob, Fireball, Halo)
PROJECTILE_BURSTS = [2, 3, 4]
# The base item: right click raises its "used" statistic, again every 4 ticks while the
# button is held; the attack repeats while held (HOLD_TICKS after the last use).
RIGHT_CLICK_ITEM = "carrot_on_a_stick"
HOLD_TICKS = 5

# enchantments on the main attack (thousandths / ticks)
SHARPNESS_PER_LEVEL = 50  # Sharpness and Power: +5% damage per level (they replace Main Attack Damage)
TYPE_BONUS_PER_LEVEL = 100  # Smite, Bane of Arthropods, Impaling: +10% per level against their mobs
FIRE_ASPECT_TICKS_PER_LEVEL = 80  # Fire Aspect: 4 s of fire per level
FLAME_TICKS = 100  # Flame: 5 s of fire
KNOCKBACK_PER_LEVEL = 0.4  # Knockback and Punch: horizontal push per level (blocks/tick)

# critical hit: ×1.5 plus Critical Damage Bonus, chance = Critical Rate (% capped)
CRIT_BASE = 1500
CRIT_RATE_CAP = 85
# final multiplier per piece of the type (thousandths); the full effect is five pieces
TYPE_BONUS = {"elemental": 20, "light": 30, "darkness": 40}
WHEEL_BONUS = 20  # per piece of a base element, against the element it beats
WEAPON_PIECES = 1  # the weapon alone (tooltip DPS); in game the worn pieces count too


def _damage_inputs() -> list[str]:
    keys = ["criticalRate", "criticalDamageBonus", "rawAttackSpeed"]
    for element in ELEMENTS:
        keys += [f"{element}Damage", f"raw{_title(element)}Damage"]
    known = {identification.key for identification in IDENTIFICATIONS}
    assert set(keys) <= known, sorted(set(keys) - known)
    return keys


# sub effects read by the damage formula (weapons:combat/damage reads #in.<key>)
DAMAGE_INPUTS = _damage_inputs()


def expected_hit(ids: dict[str, int], ranges: dict[str, tuple[int, int]], sharp: int, pieces: dict[str, int] | None = None) -> int:
    """weapons:combat/damage in mode 1, step by step: TWICE the expected damage of one hit
    against a neutral target. `pieces`: pieces of each damage type worn (default: the weapon
    alone, one piece of each of its types)."""
    if pieces is None:
        pieces = {damage_type: WEAPON_PIECES for damage_type in ranges}

    def get(key: str) -> int:
        return ids.get(key, 0)

    rate = min(CRIT_RATE_CAP, max(0, get("criticalRate")))
    crit = CRIT_BASE + get("criticalDamageBonus") * 10
    crit_factor = 1000 + (crit - 1000) * rate // 100
    total = 0
    for damage_type in DAMAGE_TYPES:
        low, high = ranges.get(damage_type, (0, 0))
        if high < 1:
            continue
        boost, raw = sharp * SHARPNESS_PER_LEVEL, 0
        for element in type_elements(damage_type):
            boost += get(f"{element}Damage") * 10
            raw += get(f"raw{_title(element)}Damage")
        hit = (low + high + raw * 2) * max(0, boost + 1000) // 1000
        hit = hit * crit_factor // 1000
        hit = hit * (1000 + TYPE_BONUS.get(damage_type, 0) * pieces.get(damage_type, 0)) // 1000
        total += max(0, hit)
    return total


def wheel_bonus(hits: dict[str, int], target: str | None, pieces: dict[str, int]) -> int:
    """Extra damage of the element wheel at the hit (weapons:combat/hit): each base element
    part that beats the target's element gets WHEEL_BONUS per piece holding that element."""
    extra = 0
    for element in BASE_ELEMENTS:
        if target is not None and WHEEL[element] == target:
            extra += hits.get(element, 0) * pieces.get(element, 0) * WHEEL_BONUS // 1000
    return extra


def dps(ids: dict[str, int], ranges: dict[str, tuple[int, int]], sharp: int, tier: int) -> int:
    """DPS in the tooltip: expected hit × 20 / ticks between attacks (tier + Attack Speed), rounded down."""
    tier = min(len(SPEED_TIERS) - 1, max(0, tier + ids.get("rawAttackSpeed", 0)))
    return expected_hit(ids, ranges, sharp) * 10 // SPEED_TIERS[tier][1]


# projectile: STEP blocks per check, STEPS checks per tick, LIFE ticks (range = product, 30 blocks);
# a projectile with its own speed (weapons.p.speed) does up to MAX_STEPS checks per tick
PROJECTILE_STEP = 0.5
PROJECTILE_STEPS = 4
PROJECTILE_MAX_STEPS = 8
PROJECTILE_LIFE = 15
# what seeks an enemy or reaches to it (a projectile that homes, a chain) aims at its chest:
# this many blocks under its eyes, when it is taller than a block (weapons:combat/chest)
CHEST_DROP = 0.45

DUMMY_IDLE_TICKS = 100  # 5 s without hits: the next hit starts a new DPS measure

# values a projectile carries (scoreboards weapons.p.<name> on its marker, #p.<name> on impact);
# burn = ticks of fire it sets (Fire Aspect, Flame);
# interval = ticks between two attacks of the weapon that shot it (for the dummy DPS);
# gravity = degrees it turns down per tick (PROJECTILE_GRAVITIES; 0: it flies straight);
# burst = blocks around where it lands in which it deals its damage (PROJECTILE_BURSTS; 0: only
# to the entity it hits); reach = percent of that burst (the Spell Range of who shot a
# projectile of an ability; 100: as written); mend = heal of the other players it flies through (hundredths of the
# 20 vanilla HP, weapons:health/heal; 0: it stops on them);
# trail = the kind of shot it is, for a trail that starts at the weapon (weapons:moves shoot,
# weapons:combat/projectile/trail; 0: the trail starts where the projectile does);
# critx = the critical hit of who shot it (thousandths), for a hit an ability makes critical;
# pierce = 1: it flies through the entities it hits, hitting each once;
# home = the entity it turns to every tick (its weapons.eid; 0: it flies straight);
# curve = how much it turns every tick to the enemy nearest to its way (percent of the way to
#   face it: the Spell Homing of who shot it, weapons:combat/projectile/curve; 0: not at all);
# speed = checks per tick (PROJECTILE_STEPS, up to PROJECTILE_MAX_STEPS);
# wide = 1: it touches the entities in a box 3 blocks across instead of 1;
# event = what an ability does where it lands (weapons:ability/landed; 0: nothing);
# arrow = 1: an arrow of a Telum weapon;
# pet = whose hit it is: 0 the player's own, 1 a pet's, 2 another thing's (a ballista, a
#   bomb): weapons:nodes/telum_beastmaster;
# image = 1: a hit of a double of Shadow Double or of an image it raised, not of the player
#   themselves (weapons:ability/acies, weapons:nodes/acies_shadow);
# clear = 1: an arrow of an archer with Clear Line: it flies through the blocks of
#   #weapons:clear_line (weapons:combat/projectile/hit_block, weapons:nodes/telum_marksman);
# factor = the share of the weapon's hit it deals (thousandths: weapons:move/scale), which
# fills the super of its owner (weapons:ability/super/hit);
# phase = 1: it goes through walls up to PHASE_THICKNESS blocks thick (weapons:combat/projectile/phase);
# <element> = the part of the damage of each base element (for the element wheel)
# deflect = 1: a blade of wind of Deflecting Wind (weapons:node/gladius/deflecting_wind)
# main = 1: a hit of the main attack (weapons:combat/payload #main): what a node does after it,
#   at the pace of the attack, is of the main attack too (one hit of the weapon, Sharpness)
PROJECTILE_PARAMS = ["owner", "life", "damage", "crit", "critx", "burn", "knockback", "smite", "bane", "impaling", "interval", "gravity", "burst", "reach",
                     "mend", "trail", "pierce", "home", "curve", "speed", "wide", "event", "arrow", "factor", "phase", "pet", "image", "clear", "deflect", "main", *BASE_ELEMENTS]
PHASE_THICKNESS = 2  # blocks
# The sub effect Spell Homing (Proposed, to tune): a projectile of an ability turns every tick
# to the enemy nearest to the point HOMING_AHEAD blocks in front of it (within HOMING_AHEAD of
# that point), by Spell Homing percent of the way to face it; never more than SPELL_HOMING_MOST.
HOMING_AHEAD = 5
SPELL_HOMING_MOST = 100
assert len(set(PROJECTILE_PARAMS)) == len(PROJECTILE_PARAMS), "two values of a projectile with the same name"

COMBAT_OBJECTIVES = [
    "weapons.pid", "weapons.cooldown", "weapons.holding",
    *[f"weapons.p.{param}" for param in PROJECTILE_PARAMS],
    "weapons.p.serial",  # number of the projectile (a Mending Bolt heals a player once)
    "weapons.p.steps",  # steps it has flown (its trail comes from the weapon on the first ones)
    "weapons.pierced",  # on an entity: the piercing projectile that went through it last (its weapons.p.serial)
    "weapons.dummy.total", "weapons.dummy.hit", "weapons.dummy.crit", "weapons.dummy.first",
    "weapons.dummy.last_time", "weapons.dummy.dps", "weapons.dummy.interval",
]


# ------------------------------------------------------------------ Health (weapons:health/*)
# Virtual health on scoreboards (weapons.hp / weapons.max_hp). Vanilla damage to a player is
# fully blocked by Resistance V; the blocked amount (statistic damage_resisted, tenths of a
# vanilla HP) becomes virtual damage × HEALTH_SCALE, reduced by docs/armour. The vanilla hearts
# show the share of virtual health left; a vanilla heal of 1 HP heals 1/20 of the max health.
# Our weapons deal virtual damage to mobs: amount / HEALTH_SCALE of vanilla damage.
# player base health: level 1 → max level, linear (base mana the same way, 100 → 200:
# landryl/abilities.py MANA_BASE, weapons:player/passives)
PLAYER_MAX_LEVEL = 100  # to confirm
BASE_HEALTH_FIRST = 100
BASE_HEALTH_MAX = 1000
HEALTH_SCALE = 25  # virtual HP per vanilla HP (a zombie's 3 HP hit = 75; a zombie has 500)


def base_health(level: int) -> int:
    """weapons:player/passives: base health of a player level (clamped to 1..PLAYER_MAX_LEVEL)."""
    level = min(PLAYER_MAX_LEVEL, max(1, level))
    return BASE_HEALTH_FIRST + (level - 1) * (BASE_HEALTH_MAX - BASE_HEALTH_FIRST) // (PLAYER_MAX_LEVEL - 1)
# Damage taken (docs/armour "Damage taken"; weapons:health/hurt): three reductions that multiply,
# each with a bound of its own, so each keeps counting when another is high (Decided, the bounds too):
# the Defence skill points (SKILL_PASSIVE, 20% at the cap), the protection enchantments (vanilla
# points × EPF_THOUSANDTHS, at most PROTECTION_CAP) and the element Defence against the element
# of the hit (its percent, between ELEMENT_DEFENCE_LEAST and ELEMENT_DEFENCE_CAP: a negative one
# adds damage). Together never more than REDUCTION_CAP.
PROTECTION_CAP = 800
ELEMENT_DEFENCE_CAP = 800
ELEMENT_DEFENCE_LEAST = -1000
REDUCTION_CAP = 900
DARKNESS_TAKEN = 40  # +4% damage taken per Darkness piece, after the reductions
LIGHT_HEAL = 30  # +3% heals per Light piece
# The sub effects of health (docs/sub-effects; Proposed, to tune):
# Life Steal ("/3s"): a hit of the player that deals damage heals them that much health, once in this many ticks at most
LIFE_STEAL_EVERY = 60
# Health Regen ("/5s"): every this many ticks the player heals their raw Health Regen × (1 + their Health Regen %)
HEALTH_REGEN_EVERY = 100
SKILL_CAP = 100
# skill point passives, thousandths per point (Dexterity: of the cooldown of the abilities,
# weapons:ability/cooldown/start; Intelligence: of the mana regen, weapons:ability/mana/regen)
SKILL_PASSIVE = {"strength": 5, "dexterity": -3, "intelligence": 5, "defence": 2, "agility": 3}
EPF_THOUSANDTHS = 40  # one vanilla protection point = 4%
# protection enchantments: points per level, and the hit category they need (None = any)
PROTECTIONS = {"protection": (1, None), "fire_protection": (2, "fire"), "blast_protection": (2, "explosion"),
               "projectile_protection": (2, "projectile"), "feather_falling": (3, "fall")}
# The enchantments the pack reads on a weapon (docs/combat "Enchantments"; Sharpness and Power
# are one bonus: the higher level counts). A weapon of the pack carries no real enchantment, so
# any other does nothing on it.
WEAPON_ENCHANTMENTS = ("sharpness", "power", "smite", "bane_of_arthropods", "impaling", "fire_aspect", "flame", "knockback", "punch")
# the equipment slot group each armour piece is worn in, as the game's enchantments name them
ARMOUR_GROUPS = {"helmet": "head", "chestplate": "chest", "leggings": "legs", "boots": "feet"}
# what the game's enchantments of an armour piece never do on a piece of the pack: it never breaks
ARMOUR_IDLE = ("unbreaking", "mending")


def acting_enchantments(vanilla) -> dict[str, list[str]]:
    """What an enchantment slot can hold to do something (weapons:enchantment/set refuses the
    rest): on a weapon, WEAPON_ENCHANTMENTS; on an armour piece, the protections the pack reads
    on any piece (PROTECTIONS) and the game's enchantments that act where the piece is worn
    (their `slots`: its group, "armor" or "any"), but ARMOUR_IDLE. `vanilla`: landryl.glyphs
    Vanilla, the game's enchantments."""
    acting = {"weapon": list(WEAPON_ENCHANTMENTS)}
    for piece, group in ARMOUR_GROUPS.items():
        acting[piece] = [name for name in vanilla.enchantments
                         if name in PROTECTIONS or (name not in ARMOUR_IDLE and {group, "armor", "any"} & set(vanilla.enchantment_slots(name)))]
    return acting


def acting_flags(vanilla) -> dict[str, dict[str, bool]]:
    """acting_enchantments() as storage weapons:db acting holds it: {kind: {enchantment: 1b}}."""
    return {kind: {name: True for name in names} for kind, names in acting_enchantments(vanilla).items()}


# damage type tag of each hit category (advancements weapons:hurt/<category>)
HIT_CATEGORIES = {"fire": "minecraft:is_fire", "explosion": "minecraft:is_explosion",
                  "projectile": "minecraft:is_projectile", "fall": "minecraft:is_fall"}
# elements an enemy hit can have (entity tag weapons.element.<element> on the attacker or projectile)
HIT_ELEMENTS = [*BASE_ELEMENTS, "light", "darkness"]
# player scoreboards kept across recomputes: health, last vanilla health seen (hundredths), hit
# flags, player level, uid of each worn armour piece
HEALTH_OBJECTIVES = [
    "weapons.hp", "weapons.health_seen", "weapons.hit_element", "weapons.player_level",
    "weapons.max_seen",  # the max health the share of the health was last kept for
    "weapons.steal_t",  # ticks before Life Steal can heal the player again
    "weapons.regen_t",  # ticks since Health Regen healed them last
    *[f"weapons.hit.{category}" for category in HIT_CATEGORIES],
    *[f"weapons.uid.{slot}" for slot in ("head", "chest", "legs", "feet")],
]


def damage_taken(vanilla_tenths: int, defence_points: int = 0, protection_points: int = 0, element_defence: int = 0, wheel: int = 0,
                 darkness_pieces: int = 0) -> int:
    """weapons:health/hurt: virtual damage of a blocked vanilla hit. `defence_points`: the
    Defence skill points; `protection_points`: the vanilla points of the protections that
    count for the hit; `element_defence`: the percent of the Defence against its element;
    `wheel` in thousandths."""
    taken = 1000 - min(1000, max(0, SKILL_PASSIVE["defence"] * min(SKILL_CAP, defence_points)))
    taken = taken * (1000 - min(PROTECTION_CAP, EPF_THOUSANDTHS * protection_points)) // 1000
    taken = taken * (1000 - min(ELEMENT_DEFENCE_CAP, max(ELEMENT_DEFENCE_LEAST, 10 * element_defence))) // 1000
    taken = max(1000 - REDUCTION_CAP, taken)
    damage = vanilla_tenths * HEALTH_SCALE // 10 * taken // 1000
    damage = damage * (1000 + wheel) // 1000
    return damage * (1000 + DARKNESS_TAKEN * darkness_pieces) // 1000
