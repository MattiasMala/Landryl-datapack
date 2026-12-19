tag @s add weapons.tripped
scoreboard players set #trip weapons.calc 0
execute as @a[tag=weapons.master, limit=1] if score @s weapons.node.hasta.tripwire matches 1.. if score @s weapons.attack matches 6 run scoreboard players set #trip weapons.calc 1
execute unless score #trip weapons.calc matches 1 run return 0
scoreboard players operation #trip.owner weapons.calc = @s weapons.t.owner
execute as @e[tag=weapons.thing, tag=!weapons.tripped, distance=..8] if score @s weapons.t.kind matches 30 if score @s weapons.t.owner = #trip.owner weapons.calc run tag @s add weapons.tripping
execute as @e[tag=weapons.tripping] at @s run function weapons:node/hasta/tripwire/spring
