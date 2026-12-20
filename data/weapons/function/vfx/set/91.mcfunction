data merge entity @s {item: {id: "minecraft:stick", count: 1, components: {"minecraft:item_model": "weapons:thing/dome_gold", "minecraft:custom_model_data": {floats: [0.0f]}, "minecraft:custom_data": {grow: {transformation: {translation: [0.0f, 1.5f, 0.0f], left_rotation: [0.0f, 0.0f, 0.0f, 1.0f], scale: [3.0f, 3.0f, 3.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 5, start_interpolation: 0}}}}, billboard: "fixed", transformation: {translation: [0.0f, 0.075f, 0.0f], left_rotation: [0.0f, 0.0f, 0.0f, 1.0f], scale: [0.15f, 0.15f, 0.15f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, brightness: {sky: 15, block: 15}}
tag @s add weapons.vfx
scoreboard players set @s weapons.vfx 29
scoreboard players set @s weapons.vfx.age 0
ride @s mount @e[tag=weapons.vfx_mount, limit=1, sort=nearest]
