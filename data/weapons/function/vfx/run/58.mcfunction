scoreboard players operation #frame_tick weapons.calc = @s weapons.vfx.age
scoreboard players set #t weapons.calc 2
scoreboard players operation #frame_tick weapons.calc %= #t weapons.calc
execute at @s run particle minecraft:dust{color: [0.486d, 0.796d, 0.353d], scale: 1.0d} ~ ~ ~ 0.1 0.1 0.1 0 1 force
