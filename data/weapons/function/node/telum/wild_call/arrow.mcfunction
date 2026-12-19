scoreboard players set #wild.pack weapons.calc 0
execute as @e[tag=weapons.wild_ally] if score @s weapons.t.owner = #p.owner weapons.calc run scoreboard players set #wild.pack weapons.calc 1
execute unless score #wild.pack weapons.calc matches 1 run return 0
scoreboard players set #wild.go weapons.calc 0
execute as @a if score @s weapons.pid = #p.owner weapons.calc if score @s weapons.node.telum.wild_call matches 1.. if score @s weapons.attack matches 2 run scoreboard players set #wild.go weapons.calc 1
execute unless score #wild.go weapons.calc matches 1 run return 0
execute as @e[tag=weapons.wild_quarry] if score @s weapons.a.wild_quarry = #p.owner weapons.calc at @s run function weapons:node/telum/wild_call/unmark
tag @e[tag=weapons.target, sort=nearest, limit=1] add weapons.wild_aim
execute as @e[tag=weapons.wild_aim, limit=1] at @s run function weapons:node/telum/wild_call/quarry
tag @e[tag=weapons.wild_aim] remove weapons.wild_aim
