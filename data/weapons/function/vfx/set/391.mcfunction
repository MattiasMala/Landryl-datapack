data merge entity @s {item: {id: "minecraft:stick", count: 1, components: {"minecraft:item_model": "weapons:vfx/circle_arcane_ground", "minecraft:custom_model_data": {floats: [0.0f]}, "minecraft:custom_data": {grow: {transformation: {translation: [0.0f, 0.06f, 0.0f], left_rotation: [0.0f, 0.0f, 0.0f, 1.0f], scale: [4.5f, 1.0f, 4.5f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 20, start_interpolation: 0}}}}, billboard: "fixed", transformation: {translation: [0.0f, 0.06f, 0.0f], left_rotation: [0.0f, 0.0f, 0.0f, 1.0f], scale: [1.8f, 1.0f, 1.8f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, brightness: {sky: 15, block: 15}, teleport_duration: 1}
tag @s add weapons.vfx
tag @s add weapons.charging
scoreboard players set @s weapons.vfx 85
scoreboard players set @s weapons.vfx.age 0
scoreboard players operation @s weapons.vfx.owner = #vfx.owner weapons.calc
