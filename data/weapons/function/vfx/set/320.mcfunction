data merge entity @s {item: {id: "minecraft:stick", count: 1, components: {"minecraft:item_model": "weapons:thing/arrow_gold", "minecraft:custom_model_data": {floats: [0.0f]}}}, billboard: "fixed", transformation: {translation: [0.0f, 0.0f, 0.0f], left_rotation: [0.0f, 0.0f, 0.0f, 1.0f], scale: [2.5f, 2.5f, 2.5f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, teleport_duration: 1}
tag @s add weapons.vfx
scoreboard players set @s weapons.vfx 81
scoreboard players set @s weapons.vfx.age 0
