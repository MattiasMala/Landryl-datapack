execute if score @s weapons.a.wild_bite matches 1.. run scoreboard players remove @s weapons.a.wild_bite 1
scoreboard players operation #wild.owner weapons.calc = @s weapons.t.owner
scoreboard players set #wild.go weapons.calc 0
execute as @a if score @s weapons.pid = #wild.owner weapons.calc if score @s weapons.node.telum.wild_call matches 1.. if score @s weapons.attack matches 2 run scoreboard players set #wild.go weapons.calc 1
execute unless score #wild.go weapons.calc matches 1 run return 0
execute as @e[distance=..32, tag=weapons.wild_quarry] if score @s weapons.a.wild_quarry = #wild.owner weapons.calc at @s run function weapons:node/telum/wild_call/alive
execute unless entity @e[tag=weapons.wild_prey] run function weapons:node/telum/wild_call/seek
execute if entity @e[tag=weapons.wild_prey] run function weapons:node/telum/wild_call/hunt
execute unless entity @e[tag=weapons.wild_prey] run function weapons:node/telum/wild_call/heel
tag @e[tag=weapons.wild_prey] remove weapons.wild_prey
