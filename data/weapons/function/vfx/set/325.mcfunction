data merge entity @s {item: {id: "minecraft:stick", count: 1, components: {"minecraft:item_model": "weapons:thing/arrow_bomb", "minecraft:custom_model_data": {floats: [0.0f]}, "minecraft:custom_data": {grow: {transformation: {translation: [0.0f, 0.0f, 0.0f], left_rotation: [0.7071f, 0.0f, 0.0f, 0.7071f], scale: [1.6f, 1.6f, 1.6f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 7, start_interpolation: 0}}}}, billboard: "fixed", transformation: {translation: [0.0f, 24.0f, 0.0f], left_rotation: [0.7071f, 0.0f, 0.0f, 0.7071f], scale: [1.6f, 1.6f, 1.6f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}}
tag @s add weapons.vfx
scoreboard players set @s weapons.vfx 83
scoreboard players set @s weapons.vfx.age 0
