scoreboard players set @s weapons.busy 2
execute if score @s weapons.move_t matches 5.. run scoreboard players set @s weapons.move_t 4
execute if score @s weapons.move_t matches 0 run data merge entity @e[type=minecraft:item_display, tag=weapons.mine, limit=1] {transformation: {translation: [-0.55f, -0.55f, 0.78f], left_rotation: [0.2903f, 0.5128f, 0.0468f, 0.8066f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 1, start_interpolation: 0}
execute if score @s weapons.move_t matches 1 run data merge entity @e[type=minecraft:item_display, tag=weapons.mine, limit=1] {transformation: {translation: [-0.36f, -0.08f, 0.58f], left_rotation: [-0.0966f, 0.8634f, -0.2292f, -0.439f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}
function weapons:move/gravis/charging
