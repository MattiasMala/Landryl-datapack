data merge entity @s {item: {id: "minecraft:stick", count: 1, components: {"minecraft:item_model": "weapons:vfx/circle_fire_ground", "minecraft:custom_model_data": {floats: [0.0f]}}}, billboard: "fixed", transformation: {translation: [0.0f, 0.08f, 0.0f], left_rotation: [0.0f, 0.0f, 0.0f, 1.0f], scale: [14.5f, 1.0f, 14.5f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, brightness: {sky: 15, block: 15}}
tag @s add weapons.vfx
scoreboard players set @s weapons.vfx 82
scoreboard players set @s weapons.vfx.age 0
