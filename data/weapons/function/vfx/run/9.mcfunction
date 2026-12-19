execute unless predicate weapons:riding run return run kill @s
scoreboard players operation #frame_tick weapons.calc = @s weapons.vfx.age
scoreboard players set #t weapons.calc 2
scoreboard players operation #frame_tick weapons.calc %= #t weapons.calc
execute if score @s weapons.vfx.age matches 160.. run kill @s
