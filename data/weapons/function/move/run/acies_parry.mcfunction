scoreboard players set @s weapons.busy 2
execute if score @s weapons.move_t matches 3.. run scoreboard players set @s weapons.move_t 2
execute if score @s weapons.move_t matches 0 run data merge entity @e[type=minecraft:item_display, tag=weapons.mine, limit=1] {transformation: {translation: [-0.55f, -0.56f, 0.75f], left_rotation: [0.3473f, 0.4865f, 0.0513f, 0.8001f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 1, start_interpolation: 0}
execute if score @s weapons.move_t matches 1 run data merge entity @e[type=minecraft:item_display, tag=weapons.mine, limit=1] {transformation: {translation: [-0.2f, -0.44f, 0.6f], left_rotation: [-0.2418f, -0.6645f, -0.3536f, 0.6124f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 1, start_interpolation: 0}
function weapons:ability/acies/riposte/guarding
