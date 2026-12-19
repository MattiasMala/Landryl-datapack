scoreboard players set @s weapons.busy 2
execute if score @s weapons.move_t matches 5.. run scoreboard players set @s weapons.move_t 4
execute if score @s weapons.move_t matches 0 run data merge entity @e[type=minecraft:item_display, tag=weapons.mine, limit=1] {transformation: {translation: [-0.55f, -0.52f, 0.6f], left_rotation: [0.4312f, 0.4423f, 0.1208f, 0.7771f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 1, start_interpolation: 0}
execute if score @s weapons.move_t matches 1 run data merge entity @e[type=minecraft:item_display, tag=weapons.mine, limit=1] {transformation: {translation: [-0.55f, -0.4f, -0.35f], left_rotation: [0.6398f, 0.3367f, 0.1151f, 0.6812f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}
function weapons:move/hasta/charging
