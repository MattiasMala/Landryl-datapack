data merge entity @s {item: {id: "minecraft:stick", count: 1, components: {"minecraft:item_model": "weapons:thing/fire_fire", "minecraft:custom_model_data": {floats: [2.0f]}}}, billboard: "fixed", transformation: {translation: [0.0f, 0.7f, 0.0f], left_rotation: [0.0f, -0.7071f, 0.0f, 0.7071f], scale: [1.4f, 1.4f, 1.4f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}}
tag @s add weapons.vfx
scoreboard players set @s weapons.vfx 24
scoreboard players set @s weapons.vfx.age 0
