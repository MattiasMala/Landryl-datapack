scoreboard players operation #track.t weapons.calc = @s weapons.a.tracked
scoreboard players set #track.n weapons.calc 20
scoreboard players operation #track.t weapons.calc %= #track.n weapons.calc
execute unless score #track.t weapons.calc matches 1 run return 0
scoreboard players operation #track.owner weapons.calc = @s weapons.a.tracked.by
scoreboard players set #track.go weapons.calc 0
execute as @a if score @s weapons.pid = #track.owner weapons.calc if score @s weapons.node.telum.tracker matches 1.. if score @s weapons.attack matches 2 run scoreboard players set #track.go weapons.calc 1
execute unless score #track.go weapons.calc matches 1 run return 0
tag @s add weapons.prey
execute as @e[type=minecraft:wolf, tag=weapons.wolf] if score @s weapons.t.owner = #track.owner weapons.calc run function weapons:node/telum/tracker/put
tag @s remove weapons.prey
