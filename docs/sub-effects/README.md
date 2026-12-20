# Sub effects (substats)

The exact list the data pack accepts, with keys and syntax, is
[current-catalog.md](current-catalog.md). This page is the design behind it.

The *sub effect* nodes of the skill trees are something else: they change how abilities act on
what is around (see [spells](../spells/README.md#skill-trees)).

## List

*Implemented*: these are the only sub effects the build accepts. The Damage ones, Critical
Rate, Critical Damage Bonus, Attack Speed, the Defence ones, Health, Healing Efficiency, Health
Regen, Life Steal, Spell Cost, Spell Cooldown, Spell Range, Spell Duration, Spell Homing,
Spell Efficiency, Max Mana, Mana Steal and Mana Regen act in game (see
[how the spell and health sub effects act](#how-the-spell-and-health-sub-effects-act)).

### Damage

| Sub effect | Unit | Status |
|---|---|---|
| Earth, Thunder, Water, Fire, Air Damage | % and raw | **Decided** |
| Light, Darkness Damage | % and raw | **Decided**; drop rule: they roll only on Light and Darkness pieces, which never roll base element substats; on base element pieces a buff of the wrong element can roll and does nothing |

### Combat

| Sub effect | Unit | Status |
|---|---|---|
| Attack Speed | tier | kept |
| Critical Rate (new) | % | **Decided**: the only source of crit chance |
| Critical Damage Bonus | % | **Decided** |

### Mana and spells

| Sub effect | Unit | Status |
|---|---|---|
| Spell Cost: one for all spells | % only | **Decided** |
| Spell Cooldown (new; negative is good) | % | **Decided** |
| Spell Duration (new) | % | **Decided** |
| Spell Range | % | **Decided** |
| Spell Efficiency (new; non-damage effects of spells: shields, buffs, push) | % | **Decided** |
| Spell Homing (how much spell projectiles curve toward the target) | % | **Decided** |
| Max Mana, Mana Steal, Mana Regen | raw | kept |

### How the spell and health sub effects act

The design names these sub effects and their units; what each one changes exactly was chosen to
build them and is **Proposed**. The numbers that are not in the tables of this page are to tune
(`landryl/abilities.py`, `landryl/combat.py`).

| Sub effect | In game | State |
|---|---|---|
| Spell Cooldown | The cooldown an ability starts is its own × (100 + Spell Cooldown)%. The Dexterity passive (−0.3% a point) is in the same pool. Never under 30% of the cooldown: the −70% cap. Only the abilities that wait for a cooldown read it: one that costs mana has no cooldown, and its recast guard is not touched. | *Implemented* (`weapons:ability/cooldown/start`) |
| Spell Range | An ability reaches further: its projectiles fly longer and their burst reaches further (Fireball), it is aimed further (Smite, Blink, Meteor...) and it hits, drags, burns and heals further around a point (the impact and the crater of Meteor, Cataclysm, a ground, the fire of a trap, the drag of Whirlpool and of the Arcane Orb, the allies Divine Storm, Smite, Sanctuary and Divine Hymn heal, the shelter of Consecration, the projectiles Sanctuary stops). What shows such an area is drawn as wide (the designer): its ring, circle, sigil or dome, its cracks, and the ground its blow heaves (the crater, 12 blocks across half of it at most). Between 50% and 200% of what is written. The attacks of the weapon do not change, nor the lines and the cones of the abilities (a sweep, Fissure, Stampede, Tidal Wave). | *Implemented* (`weapons:ability/range`, `ranged()`; `reach` of `vfx()`, `dress()`, `cracks()` and `impact()`) |
| Spell Duration | What an ability leaves to stay lasts longer: the walls and grounds (Flame Wall, Consecration, Sanctuary, the crater of Meteor, the fire of a trap, Spearfield, Whirlpool, the dark of Nightfall), the totem, the pets and summons (the wolf, the shades), the images (the double of Shadow Double, Blink, the lure of a Whistling Arrow), the machines (the ballista, a mine, a trap that waits), and what the other nodes of the trees leave to stay (pools, puddles, burning or hallowed grounds, the hammer of Beacon, the souls of Soul Lantern, the lights of Lantern: the page of each style says which). Also, by the designer, the hawk of Hawk Strike circling its prey (and the arrows' 20% more on it for as long), Blast Rain (its blasts go on, the points of its scatter coming round again) and the blades of Umbral Blades (in whole cuts of half a second, rounded down). A flight, a fall, a fuse and a wait do not change; nor do the other marks and holds on the enemies and the timed boosts of the player. At least 50% of what is written, no most (the designer: none for now). | *Implemented* (`lasting` kinds, `weapons:ability/duration/life`, `lasting()`) |
| Spell Homing | A projectile of an ability turns every tick to the enemy nearest to its way (the nearest to the point 5 blocks in front of it, within 5 blocks of that point), by Spell Homing percent of the way to face it; 100% at most. Not the projectiles that seek an enemy already (Arcane Missiles, the skull of Soul Rend), nor what is thrown to lie where it lands (a trap, a mine), nor the shots whose text has them fly straight through what they hit (Piercing Shot, Skewer, Snipe), nor the attacks of the weapon. | *Implemented* (`weapons:combat/projectile/curve`) |
| Spell Efficiency | What is not damage in an ability, by the efficiency of the player who cast it: the heals it gives, to its player or to allies (Divine Storm, Smite, Sanctuary, Divine Ire, Divine Hymn, the heals of Judgment, Avenging Wrath, Bloodthirst, Berserk and Soul Rend), on top of the Healing Efficiency of who is healed; how hard it pushes the enemies (Intimidating Cry, Rising Cut, Fissure, Stampede) and how hard it drags them (Whirlpool, Arcane Orb); and the boosts and shields of the abilities, damage dealt or taken for a while ("shields, buffs" in the design; the numbers chosen here at the designer's word, **Proposed**): what a boost adds and what a shield takes away × the efficiency, a shield leaving 10% of a hit at least (`SHIELD_LEAST`). So at 150%: Sunder 37.5% more taken, Hawk Strike's arrows 30% more, Intimidating Cry's swings 2.5 times, Shadowstep's next hit 75% more, Berserk's swings 60% more; Consecration 22.5% less taken, Challenge 7.5% less for each enemy, Unbreakable 90% less. Between 50% and 200% of what is written. As written: a pull that must land on a point (Harpoon, Death Grip), the levels of Knockback, the heals and pushes of the attacks and of the other nodes of the trees, a shield that already takes everything (Brace from the front, Hundred Cuts), and the drawbacks (Berserk's 20% more taken). | *Implemented* (`weapons:ability/efficiency`, `boost()`) |
| Spell Cost | The mana of an ability is its own × (100 + Spell Cost)%, never under 30% of what is written: the −70% cap ([spells](../spells/README.md#mana)). | *Implemented* (`weapons:ability/mana/cost`) |
| Max Mana | The most mana a player holds is the base of their level plus their raw Max Mana. A pool larger than the new most is cut to it; a smaller one is not refilled. | *Implemented* (`weapons:player/passives`) |
| Mana Steal | A hit of the player that deals damage gives that much mana, once every 3 s (the "/3s" of its unit). | *Implemented* (`weapons:ability/mana/steal`) |
| Mana Regen | Every 5 s (the "/5s" of its unit) the player gains 12 + Mana Regen mana (never below nothing), × (100% + the Intelligence passive), given a little every tick. | *Implemented* (`weapons:ability/mana/regen`) |
| Life Steal | A hit of the player that deals damage heals them that much health, once every 3 s (the "/3s" of its unit). Healing Efficiency adds to it, as to every heal. | *Implemented* (`weapons:health/steal`) |
| Health Regen | Every 5 s (the "/5s" of its range) the player heals Health Regen Raw × (1 + Health Regen %). The % alone heals nothing. | *Implemented* (`weapons:health/regen`) |

### Defence and health

| Sub effect | Unit | Status |
|---|---|---|
| Earth, Thunder, Water, Fire, Air, Light, Darkness Defence | % | **Decided**: against enemy hits of that element; *Implemented*. Fire Protection stays the vanilla enchantment for fire and lava |
| Health, Health Regen (raw), Health Regen (%), Life Steal, Healing Efficiency | — | kept; *Implemented* |

### Removed

**Decided**, *Implemented* (the build rejects them and says why):

| Sub effect | Reason |
|---|---|
| Damage (generic, % and raw) | It would take substat slots away from the element substats, and Elemental's advantage with them |
| Spell Damage (generic and per element, % and raw) | Same as generic damage |
| Main Attack Damage (per element, % and raw), Main Attack Range | — |
| 1st to 4th Spell Cost (% and raw) | Replaced by one Spell Cost % |
| Skill points (Strength, Dexterity, Intelligence, Defence, Agility) | They become armour stats (see [skill points](#skill-points)) |
| Walk Speed, Sprint, Sprint Regen, Jump Height | The whole mobility block is removed; Agility gives Walk Speed |
| Poison, Slow Enemy, Weaken Enemy | They were going to be skill tree nodes; potion effects now stay out of the trees, so where they go is **Open** (see [spells](../spells/README.md)) |
| Stealing, Reflection, Exploding | They become Apex passives or skill tree nodes |
| Combat XP, Loot Quality, Gathering XP and their leveled versions | Dead rolls on dungeon gear |
| Potion effects on the weapon | Removed; they stay out of the skill trees too (see [spells](../spells/README.md)) |
| Neutral and Elemental substats | No Neutral damage; Elemental takes the base elements' buffs |

## Skill points

**Decided.** Strength, Dexterity, Intelligence, Defence and Agility are not substats: they are a
separate block on armour (three per piece: primary by archetype, secondary chosen, tertiary
random), up to 100 per stat over the build, with utility passives only. Full design:
[armour](../armour/README.md#skill-point-block).

| Stat | Passive per point | At 100 |
|---|---|---|
| Strength | +0.5% Max Health | +50% |
| Dexterity | −0.3% Spell Cooldown | −30% |
| Intelligence | +0.5% Mana Regen | +50% |
| Defence | −0.2% damage taken | −20% |
| Agility | +0.3% Walk Speed (the only source: there is no Walk Speed substat) | +30% |

A passive adds to the substats of the same kind in one pool, and the global caps apply to the
sum. *Implemented*: skill points are gone from weapons and from the damage formula; the
passives of all five stats act (Intelligence: `weapons:ability/mana/regen`).

## Roll rules

| Rule | Status |
|---|---|
| At most **one element Damage %** per piece, of any of the seven elements: Fire Damage % and Water Damage % can't be on the same piece. | **Decided**, *Implemented* (`weapons:stat/set`) |
| At most **one raw Damage per element** per piece: raw Fire + raw Water + raw Earth together are fine, two raw Fire are not. Elemental can stack five different raws on one piece; Light and Darkness have one raw each. | **Decided**, *Implemented* |
| Every other substat can repeat, up to all slots of the piece (e.g. 7 x Critical Rate). | **Decided**, *Implemented* |
| Bonuses add up over the whole build, then apply once: `(base + all raw) x (1 + all %)`. Elemental adds every element's % plainly, with no division. | **Decided**, *Implemented* (weapon only) |
| A buff of the wrong type (a Darkness buff on a Fire weapon) does nothing, but is allowed: part of the roll luck. | **Decided**, *Implemented* |
| Global caps: Critical Rate 85%, Spell Cost and Spell Cooldown −70%, Attack Speed at the top tier, no cap on raw. | **Decided**, *Implemented* |

## Ranges

**Decided** as starting values for Solis (Tier 5), to test:

| Substat | Range per roll | Note |
|---|---|---|
| Element Damage % | 5%-30% | one per piece |
| Light / Darkness Damage % | 10%-45% | one per piece, only on Light/Darkness pieces |
| Raw element damage | 8%-12% of a Solis weapon's base damage | one per element; no cap |
| Critical Rate | 2%-5% | cap 85% |
| Critical Damage Bonus | 5%-15% | crit base x1.5 |
| Spell Cost, Spell Cooldown | −3% to −10% | cap −70% |
| Spell Range, Spell Duration, Spell Efficiency, Spell Homing, element Defence %, Health Regen %, Healing Efficiency | 5%-20% | |

- **Decided.** Raw ranges of lower tiers: the Solis range times Cinis x0.2, Viridis x0.4, Aether
  x0.6, Arcanum x0.8.
- **Decided** by the designer: every item can have every substat; the admin panel lists them
  all, the Damage substats (% and raw) only of the elements of the copy (its base damage, or
  the elements of an armour piece; Elemental: the five base elements). The Defence of every
  element is listed. *Implemented* (`landryl/weapon.py`): a definition writes the ranges of the
  substats it names; the others take the ranges of this table (`SOLIS_RANGES`; raw element
  damage `RAW_DAMAGE_SHARE` of the base damage per hit of a Solis weapon of the definition's
  category and speed, for armour of a Solis weapon at Normal speed), their raw values times the
  share of the tier. The ranges a definition writes are not scaled at its other tiers.
- **Decided.** Raw substats that are not damage, Solis range, Cinis = Solis × 0.2:

| Substat | Cinis | Solis |
|---|---|---|
| Health | +30 to +70 | +150 to +350 |
| Health Regen Raw | +4 to +10 /5s | +20 to +50 /5s |
| Life Steal | +6 to +16 /3s | +30 to +80 /3s |
| Max Mana | +3 to +7 | +15 to +35 |
| Mana Regen | +1 to +3 /5s | +5 to +15 /5s |
| Mana Steal | +1 to +2 /3s | +5 to +12 /3s |

Why raw stays useful: it goes before the %, so it scales with everything, and it adds to every
hit, so it is strongest on fast weapons and multi-hit spells.
