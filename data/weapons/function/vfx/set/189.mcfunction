data merge entity @s {item: {id: "minecraft:stick", count: 1, components: {"minecraft:item_model": "weapons:vfx/mark_challenged_frost_board", "minecraft:custom_model_data": {floats: [0.0f]}}}, billboard: "center", transformation: {translation: [0.0f, 1.45f, 0.0f], left_rotation: [0.0f, 0.0f, 0.0f, 1.0f], scale: [0.6f, 0.6f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, brightness: {sky: 15, block: 15}}
tag @s add weapons.vfx
tag @s add weapons.icon.challenged
scoreboard players set @s weapons.vfx 39
scoreboard players set @s weapons.vfx.age 0
ride @s mount @e[tag=weapons.vfx_mount, limit=1, sort=nearest]
