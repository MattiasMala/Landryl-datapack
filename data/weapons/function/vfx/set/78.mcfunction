data merge entity @s {item: {id: "minecraft:stick", count: 1, components: {"minecraft:item_model": "weapons:vfx/flame_fire_wall", "minecraft:custom_model_data": {floats: [0.0f]}, "minecraft:custom_data": {grow: {transformation: {translation: [0.0f, 0.0f, 5.0f], left_rotation: [0.0f, 0.0f, 0.0f, 1.0f], scale: [1.1f, 1.65f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 11, start_interpolation: 0}}}}, billboard: "fixed", transformation: {translation: [0.0f, 0.0f, 0.0f], left_rotation: [0.0f, 0.0f, 0.0f, 1.0f], scale: [0.495f, 0.7425f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, brightness: {sky: 15, block: 15}}
tag @s add weapons.vfx
scoreboard players set @s weapons.vfx 27
scoreboard players set @s weapons.vfx.age 0
