data merge entity @s {item: {id: "minecraft:stick", count: 1, components: {"minecraft:item_model": "weapons:vfx/circle_wind_ground", "minecraft:custom_model_data": {floats: [3.0f]}}}, billboard: "fixed", transformation: {translation: [0.0f, 0.06f, 0.0f], left_rotation: [0.0f, 0.0f, 0.0f, 1.0f], scale: [1.6f, 1.0f, 1.6f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, brightness: {sky: 15, block: 15}, teleport_duration: 1}
tag @s add weapons.vfx
tag @s add weapons.redash
scoreboard players set @s weapons.vfx 42
scoreboard players set @s weapons.vfx.age 0
scoreboard players operation @s weapons.vfx.owner = #vfx.owner weapons.calc
