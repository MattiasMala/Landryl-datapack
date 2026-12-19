data merge entity @s {item: {id: "minecraft:stick", count: 1, components: {"minecraft:item_model": "weapons:thing/black_hole", "minecraft:custom_model_data": {floats: [0.0f]}}}, billboard: "fixed", transformation: {translation: [0.0f, 0.0f, 0.0f], left_rotation: [-0.1196f, -0.0233f, -0.1894f, 0.9743f], scale: [2.0f, 2.0f, 2.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, brightness: {sky: 15, block: 15}, teleport_duration: 1}
tag @s add weapons.vfx
scoreboard players set @s weapons.vfx 27
scoreboard players set @s weapons.vfx.age 0
