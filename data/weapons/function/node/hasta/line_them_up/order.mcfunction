scoreboard players set #lineup weapons.calc 0
execute unless score @s weapons.attack matches 6 run return 0
scoreboard players set #line weapons.calc 0
execute if score @s weapons.move matches 68 run scoreboard players set #line weapons.calc 1
execute if score @s weapons.move matches 69 run scoreboard players set #line weapons.calc 1
execute if score @s weapons.move matches 71 run scoreboard players set #line weapons.calc 1
execute if score @s weapons.move matches 75 run scoreboard players set #line weapons.calc 1
execute unless score #line weapons.calc matches 1 run return 0
tag @e[type=minecraft:armor_stand, tag=weapons.target, tag=!weapons.dummy] remove weapons.target
tag @e[tag=weapons.thing, tag=weapons.target] remove weapons.target
tag @e[tag=weapons.companion, tag=weapons.target] remove weapons.target
scoreboard players set @e[tag=weapons.target] weapons.a.line_order 0
scoreboard players set #lineup weapons.calc 1
execute as @e[tag=weapons.target, tag=!weapons.lined, sort=nearest, limit=1] run function weapons:node/hasta/line_them_up/order/nested_execute_0
execute as @e[tag=weapons.target, tag=!weapons.lined, sort=nearest, limit=1] run function weapons:node/hasta/line_them_up/order/nested_execute_1
execute as @e[tag=weapons.target, tag=!weapons.lined, sort=nearest, limit=1] run function weapons:node/hasta/line_them_up/order/nested_execute_2
execute as @e[tag=weapons.target, tag=!weapons.lined, sort=nearest, limit=1] run function weapons:node/hasta/line_them_up/order/nested_execute_3
execute as @e[tag=weapons.target, tag=!weapons.lined, sort=nearest, limit=1] run function weapons:node/hasta/line_them_up/order/nested_execute_4
execute as @e[tag=weapons.target, tag=!weapons.lined, sort=nearest, limit=1] run function weapons:node/hasta/line_them_up/order/nested_execute_5
execute as @e[tag=weapons.target, tag=!weapons.lined, sort=nearest, limit=1] run function weapons:node/hasta/line_them_up/order/nested_execute_6
execute as @e[tag=weapons.target, tag=!weapons.lined, sort=nearest, limit=1] run function weapons:node/hasta/line_them_up/order/nested_execute_7
tag @e[tag=weapons.lined] remove weapons.lined
