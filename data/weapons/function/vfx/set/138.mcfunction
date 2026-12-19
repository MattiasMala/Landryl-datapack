data merge entity @s {item: {id: "minecraft:stick", count: 1, components: {"minecraft:item_model": "weapons:vfx/slash_wind_ground", "minecraft:custom_model_data": {floats: [0.0f]}}}, billboard: "fixed", transformation: {translation: [0.0f, 0.0f, 0.0f], left_rotation: [0.0f, 0.0f, -0.7071f, 0.7071f], scale: [-5.0f, 1.0f, 5.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, brightness: {sky: 15, block: 15}}
tag @s add weapons.vfx
scoreboard players set @s weapons.vfx 16
scoreboard players set @s weapons.vfx.age 0
