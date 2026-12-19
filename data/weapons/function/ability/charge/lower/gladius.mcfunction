item modify entity @s weapon.mainhand weapons:move/hide
function weapons:move/display/mine
data merge entity @e[type=minecraft:item_display, tag=weapons.mine, limit=1] {transformation: {translation: [-0.6f, -0.5f, 0.8f], left_rotation: [0.3208f, 0.4795f, 0.0688f, 0.8139f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}
tag @e[type=minecraft:item_display, tag=weapons.mine] remove weapons.mine
function weapons:move/finish
