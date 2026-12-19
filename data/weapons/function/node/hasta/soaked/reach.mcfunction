function weapons:node/hasta/soaked/wet
execute unless score #wet weapons.calc matches 1 run return 0
scoreboard players operation @s weapons.a.soaked_bolt = #p.factor weapons.calc
scoreboard players set @s weapons.a.soaked_arc 1
scoreboard players operation @s weapons.a.soaked_arc.by = #p.owner weapons.calc
tag @s add weapons.marked
