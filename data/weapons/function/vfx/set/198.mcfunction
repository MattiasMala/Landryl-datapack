data merge entity @s {item: {id: "minecraft:stick", count: 1, components: {"minecraft:item_model": "weapons:vfx/flame_blood_stand", "minecraft:custom_model_data": {floats: [0.0f]}}}, billboard: "vertical", transformation: {translation: [0.0f, 0.0f, 0.0f], left_rotation: [0.0f, 0.0f, 0.0f, 1.0f], scale: [1.6f, 2.4f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, brightness: {sky: 15, block: 15}, teleport_duration: 1}
tag @s add weapons.vfx
tag @s add weapons.berserk
scoreboard players set @s weapons.vfx 50
scoreboard players set @s weapons.vfx.age 0
scoreboard players operation @s weapons.vfx.owner = #vfx.owner weapons.calc
