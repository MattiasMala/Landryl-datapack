scoreboard players operation #tumble weapons.calc = @s weapons.vfx.age
scoreboard players remove #tumble weapons.calc 1
scoreboard players set #t weapons.calc 8
scoreboard players operation #tumble weapons.calc %= #t weapons.calc
execute if score #tumble weapons.calc matches 0 run data merge entity @s {start_interpolation: 0, interpolation_duration: 2, transformation: {left_rotation: [0.7071f, 0.0f, 0.0f, 0.7071f]}}
execute if score #tumble weapons.calc matches 2 run data merge entity @s {start_interpolation: 0, interpolation_duration: 2, transformation: {left_rotation: [1.0f, 0.0f, 0.0f, 0.0f]}}
execute if score #tumble weapons.calc matches 4 run data merge entity @s {start_interpolation: 0, interpolation_duration: 2, transformation: {left_rotation: [0.7071f, 0.0f, 0.0f, -0.7071f]}}
execute if score #tumble weapons.calc matches 6 run data merge entity @s {start_interpolation: 0, interpolation_duration: 2, transformation: {left_rotation: [0.0f, 0.0f, 0.0f, -1.0f]}}
scoreboard players operation #frame_tick weapons.calc = @s weapons.vfx.age
scoreboard players set #t weapons.calc 2
scoreboard players operation #frame_tick weapons.calc %= #t weapons.calc
execute at @s run particle minecraft:dust{color: [0.949d, 0.831d, 0.416d], scale: 1.0d} ~ ~ ~ 0.1 0.1 0.1 0 1 force
