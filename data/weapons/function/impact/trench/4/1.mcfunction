scoreboard players set #i.chip weapons.calc 5
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, -0.185f, 0.0f], left_rotation: [0.0137f, -0.0653f, -0.1452f, 0.9871f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^ ^ ^1 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, -0.002f, 0.0f], left_rotation: [-0.0631f, -0.1095f, 0.2352f, 0.9637f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^ ^ ^2 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, -0.108f, 0.0f], left_rotation: [-0.0369f, 0.0734f, -0.1274f, 0.9884f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^ ^ ^3 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
scoreboard players set #i.chip weapons.calc 3
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, -0.278f, 0.0f], left_rotation: [0.0f, 0.0f, 0.1799f, 0.9837f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^1 ^ ^3 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
scoreboard players set #i.chip weapons.calc 5
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, -0.099f, 0.0f], left_rotation: [0.0049f, -0.0753f, 0.2022f, 0.9764f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^ ^ ^4 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
