execute if score @s weapons.move_t matches 0 run data merge entity @e[type=minecraft:item_display, tag=weapons.mine, limit=1] {transformation: {translation: [-0.44f, -0.42f, 0.85f], left_rotation: [0.5321f, 0.599f, -0.2913f, 0.5226f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 1, start_interpolation: 0}
execute if score @s weapons.move_t matches 9 run data merge entity @e[type=minecraft:item_display, tag=weapons.mine, limit=1] {transformation: {translation: [-0.55f, -0.55f, 0.78f], left_rotation: [0.2903f, 0.5128f, 0.0468f, 0.8066f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}
execute if score @s weapons.move_t matches 0 run function weapons:ability/gravis/bull_rush/go
function weapons:ability/gravis/bull_rush/carry
execute if score @s weapons.move_t matches 10 run function weapons:ability/gravis/bull_rush/done
execute if score @s weapons.move_t matches 12.. run function weapons:move/finish
