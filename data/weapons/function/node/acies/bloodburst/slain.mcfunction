execute unless score #hit_crit weapons.calc matches 1 run return 0
scoreboard players set #burst weapons.calc 0
execute as @a[tag=weapons.owner, limit=1] if score @s weapons.node.acies.bloodburst matches 1.. if score @s weapons.attack matches 3 run scoreboard players set #burst weapons.calc 1
execute unless score #burst weapons.calc matches 1 run return 0
scoreboard players operation #burst weapons.calc = #dealt weapons.calc
scoreboard players set #t weapons.calc 2
scoreboard players operation #burst weapons.calc /= #t weapons.calc
execute unless score #burst weapons.calc matches 1.. run return 0
execute as @a[tag=weapons.owner, limit=1] run function weapons:node/acies/bloodburst/slain/nested_execute_0
