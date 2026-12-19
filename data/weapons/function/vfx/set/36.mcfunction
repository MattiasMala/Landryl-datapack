data merge entity @s {item: {id: "minecraft:stick", count: 1, components: {"minecraft:item_model": "weapons:vfx/shield_shadow_wall", "minecraft:custom_model_data": {floats: [0.0f]}}}, billboard: "fixed", transformation: {translation: [0.0f, -0.5f, 1.0f], left_rotation: [0.0f, 0.0f, 0.0f, 1.0f], scale: [1.3f, 1.3f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, brightness: {sky: 15, block: 15}}
tag @s add weapons.vfx
tag @s add weapons.d_parry
scoreboard players set @s weapons.vfx 13
scoreboard players set @s weapons.vfx.age 0
ride @s mount @e[tag=weapons.vfx_mount, limit=1, sort=nearest]
