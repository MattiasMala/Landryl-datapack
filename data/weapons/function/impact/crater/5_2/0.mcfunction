scoreboard players set #i.chip weapons.calc 7
execute positioned ^ ^ ^ align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
scoreboard players set #i.chip weapons.calc 6
execute positioned ^-1 ^ ^ align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^ ^ ^-1 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^ ^ ^1 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^1 ^ ^ align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
scoreboard players set #i.chip weapons.calc 5
execute positioned ^-1 ^ ^-1 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-1 ^ ^1 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^1 ^ ^-1 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^1 ^ ^1 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
scoreboard players set #i.chip weapons.calc 4
execute positioned ^-2 ^ ^ align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^ ^ ^-2 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^ ^ ^2 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^2 ^ ^ align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.178f, 0.0f], left_rotation: [0.0926f, -0.0442f, -0.1583f, 0.982f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-2 ^ ^-1 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.087f, 0.0f], left_rotation: [-0.0768f, 0.0236f, -0.1212f, 0.9894f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-2 ^ ^1 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.161f, 0.0f], left_rotation: [0.1515f, 0.0239f, -0.0422f, 0.9873f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-1 ^ ^-2 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.154f, 0.0f], left_rotation: [-0.08f, -0.1251f, -0.0936f, 0.9845f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-1 ^ ^2 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.072f, 0.0f], left_rotation: [0.1737f, 0.1246f, 0.0796f, 0.9736f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^1 ^ ^-2 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.043f, 0.0f], left_rotation: [-0.0948f, 0.0065f, 0.1267f, 0.9874f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^1 ^ ^2 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.129f, 0.0f], left_rotation: [0.1046f, 0.1035f, 0.2112f, 0.9663f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^2 ^ ^-1 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.152f, 0.0f], left_rotation: [-0.0671f, -0.056f, 0.0974f, 0.9914f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^2 ^ ^1 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
scoreboard players set #i.chip weapons.calc 3
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.125f, 0.0f], left_rotation: [0.2168f, -0.0059f, -0.1442f, 0.9655f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-2 ^ ^-2 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.18f, 0.0f], left_rotation: [-0.0753f, -0.1017f, -0.1639f, 0.9783f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-2 ^ ^2 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.105f, 0.0f], left_rotation: [0.1494f, -0.1007f, 0.0151f, 0.9835f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^2 ^ ^-2 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.239f, 0.0f], left_rotation: [-0.0543f, 0.073f, 0.1345f, 0.9867f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^2 ^ ^2 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.092f, 0.0f], left_rotation: [0.0571f, -0.0271f, -0.2054f, 0.9766f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-3 ^ ^ align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^ ^ ^-3 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.095f, 0.0f], left_rotation: [-0.2174f, 0.0656f, -0.0474f, 0.9727f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^ ^ ^3 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.138f, 0.0f], left_rotation: [0.078f, -0.0367f, 0.2532f, 0.9636f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^3 ^ ^ align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^-3 ^ ^-1 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-3 ^ ^1 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-1 ^ ^-3 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.181f, 0.0f], left_rotation: [-0.1784f, 0.1089f, -0.0578f, 0.9762f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-1 ^ ^3 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^1 ^ ^-3 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^1 ^ ^3 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.092f, 0.0f], left_rotation: [0.061f, 0.0855f, 0.1949f, 0.9752f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^3 ^ ^-1 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^3 ^ ^1 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
scoreboard players set #i.chip weapons.calc 2
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.156f, 0.0f], left_rotation: [0.1796f, -0.0353f, -0.1432f, 0.9726f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-3 ^ ^-2 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^-3 ^ ^2 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.049f, 0.0f], left_rotation: [0.1835f, -0.006f, -0.1334f, 0.9739f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-2 ^ ^-3 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.154f, 0.0f], left_rotation: [-0.1529f, -0.0378f, -0.1862f, 0.9698f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-2 ^ ^3 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^2 ^ ^-3 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^2 ^ ^3 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.05f, 0.0f], left_rotation: [0.162f, -0.0835f, 0.1935f, 0.964f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^3 ^ ^-2 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.112f, 0.0f], left_rotation: [-0.1098f, -0.0203f, 0.2097f, 0.9714f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^3 ^ ^2 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
scoreboard players set #i.chip weapons.calc 1
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.029f, 0.0f], left_rotation: [0.1032f, 0.0711f, -0.2776f, 0.9525f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-4 ^ ^ align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^ ^ ^-4 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.058f, 0.0f], left_rotation: [-0.2041f, 0.1081f, -0.0586f, 0.9712f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^ ^ ^4 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.03f, 0.0f], left_rotation: [0.038f, 0.0132f, 0.2151f, 0.9758f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^4 ^ ^ align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.0f, 0.0f], left_rotation: [0.0186f, -0.0642f, -0.1943f, 0.9787f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-4 ^ ^-1 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.009f, 0.0f], left_rotation: [-0.1571f, -0.092f, -0.2024f, 0.9622f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-4 ^ ^1 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, -0.046f, 0.0f], left_rotation: [0.2825f, 0.0207f, -0.075f, 0.9561f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-1 ^ ^-4 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, -0.066f, 0.0f], left_rotation: [-0.2559f, -0.0919f, -0.0694f, 0.9598f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-1 ^ ^4 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^1 ^ ^-4 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, -0.098f, 0.0f], left_rotation: [-0.2447f, -0.0259f, 0.08f, 0.966f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^1 ^ ^4 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, -0.047f, 0.0f], left_rotation: [0.0489f, 0.0952f, 0.2924f, 0.9503f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^4 ^ ^-1 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, -0.048f, 0.0f], left_rotation: [-0.0574f, 0.1121f, 0.2161f, 0.9682f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^4 ^ ^1 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^-3 ^ ^-3 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, -0.013f, 0.0f], left_rotation: [-0.1215f, 0.0534f, -0.1623f, 0.9778f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-3 ^ ^3 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.015f, 0.0f], left_rotation: [0.2149f, 0.1258f, 0.1556f, 0.9559f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^3 ^ ^-3 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, -0.132f, 0.0f], left_rotation: [-0.1475f, 0.017f, 0.2496f, 0.9569f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^3 ^ ^3 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^-4 ^ ^-2 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-4 ^ ^2 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, -0.218f, 0.0f], left_rotation: [0.2746f, -0.0112f, -0.0588f, 0.9597f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-2 ^ ^-4 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, -0.207f, 0.0f], left_rotation: [-0.2078f, 0.0658f, -0.0532f, 0.9745f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-2 ^ ^4 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, -0.142f, 0.0f], left_rotation: [0.3042f, -0.0277f, 0.0819f, 0.9487f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^2 ^ ^-4 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^2 ^ ^4 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^4 ^ ^-2 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^4 ^ ^2 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-5 ^ ^ align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-4 ^ ^-3 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-4 ^ ^3 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-3 ^ ^-4 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-3 ^ ^4 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, -0.388f, 0.0f], left_rotation: [0.2143f, 0.1256f, -0.0375f, 0.9679f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^ ^ ^-5 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, -0.362f, 0.0f], left_rotation: [-0.279f, -0.1019f, -0.0186f, 0.9547f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^ ^ ^5 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, -0.328f, 0.0f], left_rotation: [0.2434f, -0.0578f, 0.2302f, 0.9404f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^3 ^ ^-4 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^3 ^ ^4 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, -0.357f, 0.0f], left_rotation: [0.1819f, 0.0273f, 0.2609f, 0.9477f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^4 ^ ^-3 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, -0.314f, 0.0f], left_rotation: [-0.1742f, 0.0206f, 0.1469f, 0.9735f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^4 ^ ^3 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^5 ^ ^ align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-5 ^ ^-1 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-5 ^ ^1 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, -0.287f, 0.0f], left_rotation: [0.3044f, 0.0513f, 0.0433f, 0.9502f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-1 ^ ^-5 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^-1 ^ ^5 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^1 ^ ^-5 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^1 ^ ^5 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, -0.415f, 0.0f], left_rotation: [0.0527f, -0.0859f, 0.2882f, 0.9523f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^5 ^ ^-1 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^5 ^ ^1 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
