data merge entity @s {item: {id: "minecraft:stick", count: 1, components: {"minecraft:item_model": "weapons:vfx/thrust_wind_beam", "minecraft:custom_model_data": {floats: [0.0f]}}}, billboard: "fixed", transformation: {translation: [0.0f, 1.0f, -3.0f], left_rotation: [0.0f, 0.0f, 0.0f, 1.0f], scale: [0.7f, 0.7f, 3.5f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, brightness: {sky: 15, block: 15}, teleport_duration: 1}
tag @s add weapons.vfx
scoreboard players set @s weapons.vfx 41
scoreboard players set @s weapons.vfx.age 0
scoreboard players operation @s weapons.vfx.owner = #vfx.owner weapons.calc
