data merge entity @s {item: {id: "minecraft:stick", count: 1, components: {"minecraft:item_model": "weapons:thing/sea_water", "minecraft:custom_model_data": {floats: [0.0f]}, "minecraft:custom_data": {grow: {transformation: {translation: [0.0f, 0.53f, 0.0f], left_rotation: [0.0f, 0.0f, 0.0f, 1.0f], scale: [3.0f, 1.5f, 3.3333f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 33, start_interpolation: 0}}}}, billboard: "fixed", transformation: {translation: [0.0f, 0.85f, 0.0f], left_rotation: [0.0f, 0.0f, 0.0f, 1.0f], scale: [3.0f, 1.5f, 3.3333f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}}
tag @s add weapons.vfx
scoreboard players set @s weapons.vfx 72
scoreboard players set @s weapons.vfx.age 0
