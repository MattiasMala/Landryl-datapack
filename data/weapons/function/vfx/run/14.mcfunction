execute unless predicate weapons:riding run return run kill @s
scoreboard players operation #frame_tick weapons.calc = @s weapons.vfx.age
scoreboard players set #t weapons.calc 6
scoreboard players operation #frame_tick weapons.calc %= #t weapons.calc
execute if score #frame_tick weapons.calc matches 3 run item modify entity @s contents weapons:vfx/frame_1
execute if score #frame_tick weapons.calc matches 0 run item modify entity @s contents weapons:vfx/frame_0
execute at @s run rotate @s ~24 ~
execute if score @s weapons.vfx.age matches 120.. run kill @s
