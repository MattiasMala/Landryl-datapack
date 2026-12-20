# As a player whose hit was just rolled (weapons:combat/payload) for anything but the main
# attack: the hit (#total and each part, #hit.<damage type>) × the pace of the weapon's own
# attack speed (weapons.speed_tier; landryl/combat.py ability_pace): what 100% of an ability is,
# a share of the weapon's damage per second that is the same for a slow weapon and a fast one.
from landryl.combat import SPEED_TIERS, ability_pace
from landryl.identifications import DAMAGE_TYPES

scoreboard players set #pace weapons.calc 1000
for pace_tier in range(len(SPEED_TIERS)):
    PACE = ability_pace(pace_tier)
    execute if score @s weapons.speed_tier matches (pace_tier) run scoreboard players set #pace weapons.calc PACE
execute if score #pace weapons.calc matches 1000 run return 0
scoreboard players operation #total weapons.calc *= #pace weapons.calc
scoreboard players operation #total weapons.calc /= #thousand weapons.calc
for paced_type in DAMAGE_TYPES:
    PACED = f"#hit.{paced_type}"
    scoreboard players operation PACED weapons.calc *= #pace weapons.calc
    scoreboard players operation PACED weapons.calc /= #thousand weapons.calc
