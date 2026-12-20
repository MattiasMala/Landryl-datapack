scoreboard players set #i.chip weapons.calc 5
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, -0.199f, 0.0f], left_rotation: [0.0995f, -0.0796f, 0.1782f, 0.9757f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ~ ~0.5 ~ positioned ^ ^ ^ align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
scoreboard players set #i.chip weapons.calc 3
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, -0.27f, 0.0f], left_rotation: [0.0f, 0.0f, 0.1659f, 0.9861f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ~ ~0.5 ~ positioned ^1 ^ ^ align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
