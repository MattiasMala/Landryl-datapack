# /function weapons:speed/tier {tier: 2}: attack speed of the held weapon by tier,
# 0 (Super Slow) to 6 (Super Fast). The DPS in the tooltip follows.
from landryl.combat import SPEED_TIERS

LAST_TIER = len(SPEED_TIERS) - 1
execute unless function weapons:instance/from_hand run return run tellraw @s {text: "Hold a weapon of this pack.", color: "red"}
execute unless data storage weapons:tmp model{kind: "weapon"} run return run tellraw @s {text: "Hold a weapon of this pack (armour has no base damage or attack speed).", color: "red"}
$scoreboard players set #tier weapons.calc $(tier)
execute unless score #tier weapons.calc matches (0)..(LAST_TIER) run return run tellraw @s {text: "The tier goes from 0 (Super Slow) to 6 (Super Fast).", color: "red"}
execute store result storage weapons:tmp instance.speed_tier int 1 run scoreboard players get #tier weapons.calc
function weapons:instance/to_hand
$tellraw @s [{text: "Attack speed: ", color: "green"}, {nbt: "speed_names[$(tier)]", storage: "weapons:db", interpret: true}]
