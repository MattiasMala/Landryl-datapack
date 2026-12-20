data merge entity @s {item: {id: "minecraft:stick", count: 1, components: {"minecraft:item_model": "weapons:thing/sky_beam_fire", "minecraft:custom_model_data": {floats: [0.0f]}}}, billboard: "fixed", transformation: {translation: [0.0f, 0.75f, 0.0f], left_rotation: [0.0f, 0.0f, 0.0f, 1.0f], scale: [2.56f, 1.5f, 2.56f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}}
tag @s add weapons.vfx
scoreboard players set @s weapons.vfx 16
scoreboard players set @s weapons.vfx.age 0
