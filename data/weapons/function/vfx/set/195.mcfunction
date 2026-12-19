data merge entity @s {item: {id: "minecraft:stick", count: 1, components: {"minecraft:item_model": "weapons:vfx/bolt_earth_stand", "minecraft:custom_model_data": {floats: [0.0f]}}}, billboard: "vertical", transformation: {translation: [0.0f, 0.0f, 0.0f], left_rotation: [0.0f, 0.0f, 0.0f, 1.0f], scale: [0.9f, 3.6f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, brightness: {sky: 15, block: 15}}
tag @s add weapons.vfx
scoreboard players set @s weapons.vfx 49
scoreboard players set @s weapons.vfx.age 0
