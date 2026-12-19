scoreboard players set #i.chip weapons.calc 7
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, -0.223f, 0.0f], left_rotation: [-0.0119f, 0.0146f, -0.0398f, 0.999f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^ ^ ^ align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
scoreboard players set #i.chip weapons.calc 1
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, -0.263f, 0.0f], left_rotation: [-0.0433f, 0.0575f, -0.2265f, 0.9713f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-1 ^ ^ align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, -0.336f, 0.0f], left_rotation: [0.2627f, 0.0312f, 0.0245f, 0.9641f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^ ^ ^-1 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, -0.261f, 0.0f], left_rotation: [-0.2795f, 0.0603f, 0.0017f, 0.9582f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^ ^ ^1 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, -0.37f, 0.0f], left_rotation: [0.0122f, -0.0278f, 0.2734f, 0.9614f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^1 ^ ^ align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
