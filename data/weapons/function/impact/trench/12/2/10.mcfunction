scoreboard players set #i.chip weapons.calc 5
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, -0.148f, 0.0f], left_rotation: [0.0477f, -0.082f, -0.2581f, 0.9614f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ~ ~0.5 ~ positioned ^ ^ ^ align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
