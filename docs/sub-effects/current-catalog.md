# Sub effects: current catalog

What the data pack accepts today (`landryl/identifications.py`), on weapons and armour; the design
behind it is in [README.md](README.md). Keys marked * are this pack's own additions.

Use: a row of `stats=[...]` in `definitions/*.bolt` is `(label, min, max)`, the range of that
substat on the item; on Apex items `(label, value)`, its fixed substats. Every substat of this
catalog can be placed on any item that is not Apex: one the definition does not name takes its
starting range ([README.md](README.md#ranges)). The unit comes from the values ("+5%", "+3/3s", "+1 tier", none = raw).
Colour: positive green, negative red; the opposite for Spell Cost and Spell Cooldown.
The same label can exist as % and as raw: "Fire Damage +20%" and "Fire Damage +30" are two
different sub effects (pool keys `fire_damage` and `fire_damage_raw`).

Acts in game: the Damage substats, the element Defence substats, and those marked "yes" (how:
[README.md](README.md#how-the-spell-and-health-sub-effects-act)).

## Damage

| Label | Unit | Key | Roll rule | Acts | Example |
|---|---|---|---|---|---|
| Earth Damage | % | `earthDamage` | one element Damage % per item | yes | `("Earth Damage", "+5%", "+30%")` |
| Earth Damage | raw | `rawEarthDamage` | once per item | yes | `("Earth Damage", "+27", "+40")` |
| Thunder Damage | % | `thunderDamage` | one element Damage % per item | yes | `("Thunder Damage", "+5%", "+30%")` |
| Thunder Damage | raw | `rawThunderDamage` | once per item | yes | `("Thunder Damage", "+27", "+40")` |
| Water Damage | % | `waterDamage` | one element Damage % per item | yes | `("Water Damage", "+5%", "+30%")` |
| Water Damage | raw | `rawWaterDamage` | once per item | yes | `("Water Damage", "+27", "+40")` |
| Fire Damage | % | `fireDamage` | one element Damage % per item | yes | `("Fire Damage", "+5%", "+30%")` |
| Fire Damage | raw | `rawFireDamage` | once per item | yes | `("Fire Damage", "+27", "+40")` |
| Air Damage | % | `airDamage` | one element Damage % per item | yes | `("Air Damage", "+5%", "+30%")` |
| Air Damage | raw | `rawAirDamage` | once per item | yes | `("Air Damage", "+27", "+40")` |
| Light Damage | % | `lightDamage`* | one element Damage % per item | yes | `("Light Damage", "+10%", "+45%")` |
| Light Damage | raw | `rawLightDamage`* | once per item | yes | `("Light Damage", "+27", "+40")` |
| Darkness Damage | % | `darknessDamage`* | one element Damage % per item | yes | `("Darkness Damage", "+10%", "+45%")` |
| Darkness Damage | raw | `rawDarknessDamage`* | once per item | yes | `("Darkness Damage", "+27", "+40")` |

## Combat

| Label | Unit | Key | Roll rule | Acts | Example |
|---|---|---|---|---|---|
| Attack Speed | tier | `rawAttackSpeed` | repeats | yes | `("Attack Speed", "+1 tier", "+1 tier")` |
| Critical Rate | % | `criticalRate`* | repeats | yes | `("Critical Rate", "+2%", "+5%")` |
| Critical Damage Bonus | % | `criticalDamageBonus` | repeats | yes | `("Critical Damage Bonus", "+5%", "+15%")` |

## Mana and spells

| Label | Unit | Key | Roll rule | Acts | Example |
|---|---|---|---|---|---|
| Spell Cost | % | `spellCost`* | repeats | yes | `("Spell Cost", "-3%", "-10%")` |
| Spell Cooldown | % | `spellCooldown`* | repeats | yes | `("Spell Cooldown", "-3%", "-10%")` |
| Spell Duration | % | `spellDuration`* | repeats | yes | `("Spell Duration", "+5%", "+20%")` |
| Spell Range | % | `spellRange` | repeats | yes | `("Spell Range", "+5%", "+20%")` |
| Spell Efficiency | % | `spellEfficiency`* | repeats | yes (heals, pushes, drags) | `("Spell Efficiency", "+5%", "+20%")` |
| Spell Homing | % | `spellHoming` | repeats | yes | `("Spell Homing", "+5%", "+20%")` |
| Max Mana | raw | `rawMaxMana` | repeats | yes | `("Max Mana", "+27", "+40")` |
| Mana Steal | /3s | `manaSteal` | repeats | yes | `("Mana Steal", "+3/3s", "+9/3s")` |
| Mana Regen | /5s | `manaRegen` | repeats | yes | `("Mana Regen", "+3/5s", "+9/5s")` |

## Defence and health

| Label | Unit | Key | Roll rule | Acts | Example |
|---|---|---|---|---|---|
| Earth Defence | % | `earthDefence` | repeats | yes | `("Earth Defence", "+5%", "+20%")` |
| Thunder Defence | % | `thunderDefence` | repeats | yes | `("Thunder Defence", "+5%", "+20%")` |
| Water Defence | % | `waterDefence` | repeats | yes | `("Water Defence", "+5%", "+20%")` |
| Fire Defence | % | `fireDefence` | repeats | yes | `("Fire Defence", "+5%", "+20%")` |
| Air Defence | % | `airDefence` | repeats | yes | `("Air Defence", "+5%", "+20%")` |
| Light Defence | % | `lightDefence`* | repeats | yes | `("Light Defence", "+5%", "+20%")` |
| Darkness Defence | % | `darknessDefence`* | repeats | yes | `("Darkness Defence", "+5%", "+20%")` |
| Health | raw | `rawHealth` | repeats | yes | `("Health", "+27", "+40")` |
| Health Regen | % | `healthRegen` | repeats | yes | `("Health Regen", "+5%", "+20%")` |
| Health Regen Raw | raw | `healthRegenRaw` | repeats | yes | `("Health Regen Raw", "+27", "+40")` |
| Life Steal | /3s | `lifeSteal` | repeats | yes | `("Life Steal", "+3/3s", "+9/3s")` |
| Healing Efficiency | % | `healingEfficiency` | repeats | yes | `("Healing Efficiency", "+5%", "+20%")` |

## Removed

The build rejects these labels and says why.

| Label | Reason |
|---|---|
| Main Attack Damage | the Sharpness/Power enchantment does it |
| Damage From Mobs | the Protection enchantment does it |
| Thorns | the Thorns enchantment does it |
| Knockback | the Knockback/Punch enchantments do it |
| Loot Bonus | the Looting enchantment does it |
| Gather Speed | the Efficiency enchantment does it |
| Damage | generic damage would take slots from the element substats |
| Spell Damage | spells use the element Damage substats |
| Main Attack Range | Main Attack Range is removed |
| Strength | skill points are armour stats, not weapon substats |
| Dexterity | skill points are armour stats, not weapon substats |
| Intelligence | skill points are armour stats, not weapon substats |
| Defence | skill points are armour stats, not weapon substats |
| Agility | skill points are armour stats, not weapon substats |
| Walk Speed | mobility substats are removed |
| Sprint | mobility substats are removed |
| Sprint Regen | mobility substats are removed |
| Jump Height | mobility substats are removed |
| Poison | it is a potion effect: no longer a sub effect, and kept out of the skill trees |
| Slow Enemy | it is a potion effect: no longer a sub effect, and kept out of the skill trees |
| Weaken Enemy | it is a potion effect: no longer a sub effect, and kept out of the skill trees |
| Stealing | it will be an Apex passive or a skill tree node |
| Reflection | it will be an Apex passive or a skill tree node |
| Exploding | it will be an Apex passive or a skill tree node |
| Combat Experience | XP and loot substats are removed |
| Loot Quality | XP and loot substats are removed |
| Gathering Experience | XP and loot substats are removed |
| Leveled Xp Bonus | XP and loot substats are removed |
| Leveled Loot Bonus | XP and loot substats are removed |
| Gather Xp Bonus | XP and loot substats are removed |
| Elemental Defence | Elemental takes the buffs of the five base elements |
| Neutral ... | there is no Neutral damage |
| Elemental ... | Elemental takes the buffs of the five base elements |
| ... Spell Damage | spells use the element Damage substats |
| ... Main Attack Damage | Main Attack Damage substats are removed |
| ... Cost (1st-4th Spell Cost, Heal Cost, ...) | there is one Spell Cost % for every spell |
