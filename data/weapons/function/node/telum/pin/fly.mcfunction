scoreboard players set #pin.go weapons.calc 0
execute as @a[tag=weapons.master, limit=1] if score @s weapons.node.telum.pin matches 1.. if score @s weapons.attack matches 2 run scoreboard players set #pin.go weapons.calc 1
execute unless score #pin.go weapons.calc matches 1 run return run function weapons:node/telum/pin/fade
particle minecraft:dust{color: [0.949d, 0.831d, 0.416d], scale: 1.0d} ~ ~0.1 ~ 0.2 0.2 0.2 0 3 force
execute if score @s weapons.t.a matches 0 at @s run function weapons:node/telum/pin/step
execute if score @s weapons.t.a matches 0 at @s run function weapons:node/telum/pin/step
execute if score @s weapons.t.a matches 0 at @s run function weapons:node/telum/pin/step
