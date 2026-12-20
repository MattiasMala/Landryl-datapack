scoreboard players set #i.chip weapons.calc 5
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, -0.103f, 0.0f], left_rotation: [-0.0723f, -0.0478f, -0.2281f, 0.9698f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ~ ~0.5 ~ positioned ^ ^ ^ align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
scoreboard players set #i.chip weapons.calc 3
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, -0.29f, 0.0f], left_rotation: [-0.0f, -0.0f, -0.1265f, 0.992f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ~ ~0.5 ~ positioned ^-1 ^ ^ align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
