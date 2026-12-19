data merge entity @s {item: {id: "minecraft:stick", count: 1, components: {"minecraft:item_model": "weapons:vfx/spark_nature_board", "minecraft:custom_model_data": {floats: [0.0f]}, "minecraft:custom_data": {grow: {transformation: {translation: [-0.17f, 1.8f, -0.98f], left_rotation: [0.0f, 0.0f, 0.0f, 1.0f], scale: [0.45f, 0.45f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 7, start_interpolation: 0}}}}, billboard: "center", transformation: {translation: [-0.17f, 0.3f, -0.98f], left_rotation: [0.0f, 0.0f, 0.0f, 1.0f], scale: [0.45f, 0.45f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, brightness: {sky: 15, block: 15}, teleport_duration: 1}
tag @s add weapons.vfx
tag @s add weapons.charging
scoreboard players set @s weapons.vfx 88
scoreboard players set @s weapons.vfx.age 0
scoreboard players operation @s weapons.vfx.owner = #vfx.owner weapons.calc
