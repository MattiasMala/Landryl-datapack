data merge entity @s {item: {id: "minecraft:stick", count: 1, components: {"minecraft:item_model": "weapons:thing/sky_beam_gold", "minecraft:custom_model_data": {floats: [0.0f]}}}, billboard: "fixed", transformation: {translation: [0.0f, 12.0f, 0.0f], left_rotation: [0.0f, 0.0f, 0.0f, 1.0f], scale: [2.88f, 24.0f, 2.88f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}}
tag @s add weapons.vfx
scoreboard players set @s weapons.vfx 2
scoreboard players set @s weapons.vfx.age 0
