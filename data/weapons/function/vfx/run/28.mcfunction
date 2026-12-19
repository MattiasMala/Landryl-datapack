execute if score @s weapons.vfx.age matches 1 run data modify entity @s {} merge from entity @s item.components."minecraft:custom_data".grow
execute unless predicate weapons:riding run return run kill @s
scoreboard players operation #frame_tick weapons.calc = @s weapons.vfx.age
scoreboard players set #t weapons.calc 6
scoreboard players operation #frame_tick weapons.calc %= #t weapons.calc
