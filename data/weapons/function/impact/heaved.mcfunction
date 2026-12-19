scoreboard players add @s weapons.heave 1
execute if entity @s[tag=weapons.chip] run return run function weapons:impact/chipped
execute if entity @s[tag=weapons.raised] at @s unless block ~ ~-1 ~ #weapons:ground run return run kill @s
execute if score @s weapons.heave matches 1 run return run data modify entity @s {} merge from entity @s item.components."minecraft:custom_data".to
execute if entity @s[tag=weapons.rubble] run return run function weapons:impact/piece/flies
execute if score @s weapons.heave < @s weapons.heave.end run return 0
execute if entity @s[tag=weapons.sinking] run return run kill @s
tag @s add weapons.sinking
scoreboard players add @s weapons.heave.end 13
data merge entity @s {transformation: {translation: [0.0f, -0.62f, 0.0f], left_rotation: [0.0f, 0.0f, 0.0f, 1.0f], scale: [0.98f, 0.98f, 0.98f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 12, start_interpolation: 0}
