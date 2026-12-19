data merge entity @s {item: {id: "minecraft:stick", count: 1, components: {"minecraft:item_model": "weapons:vfx/orb_gold_board", "minecraft:custom_model_data": {floats: [0.0f]}, "minecraft:custom_data": {grow: {transformation: {translation: [0.0f, 2.5f, 0.0f], left_rotation: [0.0f, 0.0f, 0.0f, 1.0f], scale: [1.4f, 1.4f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 59, start_interpolation: 0}}}}, billboard: "center", transformation: {translation: [0.0f, 2.5f, 0.0f], left_rotation: [0.0f, 0.0f, 0.0f, 1.0f], scale: [0.28f, 0.28f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, brightness: {sky: 15, block: 15}, teleport_duration: 1}
tag @s add weapons.vfx
tag @s add weapons.ire
scoreboard players set @s weapons.vfx 30
scoreboard players set @s weapons.vfx.age 0
scoreboard players operation @s weapons.vfx.owner = #vfx.owner weapons.calc
