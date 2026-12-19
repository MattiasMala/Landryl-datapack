scoreboard players set @s weapons.busy 2
execute if score @s weapons.move_t matches 3.. run scoreboard players set @s weapons.move_t 2
execute if score @s weapons.move_t matches 0 run data merge entity @e[type=minecraft:item_display, tag=weapons.mine, limit=1] {transformation: {translation: [-0.3f, -0.25f, 0.0f], left_rotation: [0.7071f, 0.0f, 0.0f, 0.7071f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 1, start_interpolation: 0}
function weapons:move/hasta/returning
