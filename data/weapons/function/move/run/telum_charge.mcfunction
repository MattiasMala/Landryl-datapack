scoreboard players set @s weapons.busy 2
execute if score @s weapons.move_t matches 7.. run scoreboard players set @s weapons.move_t 6
execute if score @s weapons.move_t matches 0 run data merge entity @e[type=minecraft:item_display, tag=weapons.mine, limit=1] {transformation: {translation: [-0.631f, -0.271f, 0.784f], left_rotation: [-0.1736f, 0.0f, 0.0f, 0.9848f], scale: [0.668f, 0.668f, 0.668f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 1, start_interpolation: 0}
execute if score @s weapons.move_t matches 3 run data merge entity @e[type=minecraft:item_display, tag=weapons.mine, limit=1] {transformation: {translation: [-0.631f, -0.271f, 0.744f], left_rotation: [-0.1736f, 0.0f, 0.0f, 0.9848f], scale: [0.668f, 0.668f, 0.668f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}
execute if score @s weapons.move_t matches 0 run item modify entity @e[type=minecraft:item_display, tag=weapons.mine, limit=1] contents weapons:move/stage_1
execute if score @s weapons.move_t matches 3 run item modify entity @e[type=minecraft:item_display, tag=weapons.mine, limit=1] contents weapons:move/stage_2
execute if score @s weapons.move_t matches 6 run item modify entity @e[type=minecraft:item_display, tag=weapons.mine, limit=1] contents weapons:move/stage_3
function weapons:move/telum/drawing
