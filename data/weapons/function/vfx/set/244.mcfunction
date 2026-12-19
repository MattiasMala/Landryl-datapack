data merge entity @s {item: {id: "minecraft:stick", count: 1, components: {"minecraft:item_model": "weapons:thing/scythe_shadow", "minecraft:custom_model_data": {floats: [0.0f]}, "minecraft:custom_data": {grow: {transformation: {translation: [0.0f, 1.1f, 0.2f], left_rotation: [0.0401f, 0.6419f, -0.0336f, 0.765f], scale: [2.0f, 2.0f, 2.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 4, start_interpolation: 0}}}}, billboard: "fixed", transformation: {translation: [0.0f, 1.1f, 0.2f], left_rotation: [0.0401f, -0.6419f, 0.0336f, 0.765f], scale: [2.0f, 2.0f, 2.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, teleport_duration: 1}
tag @s add weapons.vfx
scoreboard players set @s weapons.vfx 59
scoreboard players set @s weapons.vfx.age 0
scoreboard players operation @s weapons.vfx.owner = #vfx.owner weapons.calc
