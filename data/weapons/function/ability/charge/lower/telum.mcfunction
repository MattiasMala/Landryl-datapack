item modify entity @s weapon.mainhand weapons:move/hide
function weapons:move/display/mine
data merge entity @e[type=minecraft:item_display, tag=weapons.mine, limit=1] {transformation: {translation: [-0.631f, -0.271f, 0.834f], left_rotation: [-0.1736f, 0.0f, 0.0f, 0.9848f], scale: [0.668f, 0.668f, 0.668f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}
item modify entity @e[type=minecraft:item_display, tag=weapons.mine, limit=1] contents weapons:move/stage_0
tag @e[type=minecraft:item_display, tag=weapons.mine] remove weapons.mine
function weapons:move/finish
