scoreboard players set #i.chip weapons.calc 7
execute positioned ^ ^ ^ align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
scoreboard players set #i.chip weapons.calc 6
execute positioned ^-1 ^ ^ align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^ ^ ^-1 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^ ^ ^1 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^1 ^ ^ align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-1 ^ ^-1 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-1 ^ ^1 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^1 ^ ^-1 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^1 ^ ^1 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
scoreboard players set #i.chip weapons.calc 5
execute positioned ^-2 ^ ^ align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^ ^ ^-2 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^ ^ ^2 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^2 ^ ^ align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-2 ^ ^-1 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-2 ^ ^1 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-1 ^ ^-2 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-1 ^ ^2 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^1 ^ ^-2 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^1 ^ ^2 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^2 ^ ^-1 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^2 ^ ^1 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-2 ^ ^-2 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-2 ^ ^2 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^2 ^ ^-2 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^2 ^ ^2 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-3 ^ ^ align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^ ^ ^-3 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^ ^ ^3 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^3 ^ ^ align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.073f, 0.0f], left_rotation: [0.1144f, -0.0627f, -0.1895f, 0.9732f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-3 ^ ^-1 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.025f, 0.0f], left_rotation: [-0.0867f, 0.0039f, -0.1156f, 0.9895f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-3 ^ ^1 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.026f, 0.0f], left_rotation: [0.0681f, -0.0566f, -0.0853f, 0.9924f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-1 ^ ^-3 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.06f, 0.0f], left_rotation: [-0.1256f, -0.0966f, -0.0944f, 0.9828f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-1 ^ ^3 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.087f, 0.0f], left_rotation: [0.1489f, 0.1059f, -0.0222f, 0.9829f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^1 ^ ^-3 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.062f, 0.0f], left_rotation: [-0.1059f, -0.0751f, -0.0167f, 0.9914f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^1 ^ ^3 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.013f, 0.0f], left_rotation: [0.0596f, 0.096f, 0.0814f, 0.9903f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^3 ^ ^-1 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.032f, 0.0f], left_rotation: [0.0181f, 0.0946f, 0.1742f, 0.98f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^3 ^ ^1 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
scoreboard players set #i.chip weapons.calc 4
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.11f, 0.0f], left_rotation: [0.0551f, -0.1072f, -0.1134f, 0.9862f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-3 ^ ^-2 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.104f, 0.0f], left_rotation: [-0.0381f, -0.0844f, -0.1598f, 0.9828f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-3 ^ ^2 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.078f, 0.0f], left_rotation: [0.0256f, -0.1f, -0.1345f, 0.9855f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-2 ^ ^-3 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.09f, 0.0f], left_rotation: [-0.1487f, -0.1141f, -0.1523f, 0.9704f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-2 ^ ^3 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.197f, 0.0f], left_rotation: [0.0497f, -0.1168f, 0.1208f, 0.9845f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^2 ^ ^-3 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.153f, 0.0f], left_rotation: [-0.0785f, 0.0182f, 0.0704f, 0.9943f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^2 ^ ^3 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.154f, 0.0f], left_rotation: [0.107f, 0.0894f, 0.0883f, 0.9863f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^3 ^ ^-2 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.227f, 0.0f], left_rotation: [-0.1472f, -0.0731f, 0.1487f, 0.9751f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^3 ^ ^2 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.228f, 0.0f], left_rotation: [-0.0119f, -0.0687f, -0.1824f, 0.9808f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-4 ^ ^ align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.119f, 0.0f], left_rotation: [0.1684f, -0.0078f, 0.004f, 0.9857f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^ ^ ^-4 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.142f, 0.0f], left_rotation: [-0.1648f, -0.0221f, -0.0645f, 0.984f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^ ^ ^4 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.14f, 0.0f], left_rotation: [0.071f, 0.0013f, 0.1976f, 0.9777f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^4 ^ ^ align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.223f, 0.0f], left_rotation: [-0.0174f, -0.0568f, -0.1161f, 0.9915f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-4 ^ ^-1 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.213f, 0.0f], left_rotation: [-0.075f, -0.0549f, -0.0945f, 0.9912f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-4 ^ ^1 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.153f, 0.0f], left_rotation: [0.2412f, 0.056f, 0.0422f, 0.9679f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-1 ^ ^-4 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.208f, 0.0f], left_rotation: [-0.1397f, -0.1004f, -0.0959f, 0.9804f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-1 ^ ^4 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.263f, 0.0f], left_rotation: [0.1337f, -0.1105f, -0.0063f, 0.9848f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^1 ^ ^-4 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.257f, 0.0f], left_rotation: [-0.2121f, -0.0546f, 0.0279f, 0.9753f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^1 ^ ^4 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.169f, 0.0f], left_rotation: [0.0095f, -0.0961f, 0.2145f, 0.9719f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^4 ^ ^-1 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^4 ^ ^1 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.228f, 0.0f], left_rotation: [0.1097f, -0.0639f, -0.172f, 0.9769f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-3 ^ ^-3 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.293f, 0.0f], left_rotation: [-0.1485f, 0.0085f, -0.0693f, 0.9864f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-3 ^ ^3 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.16f, 0.0f], left_rotation: [0.1194f, 0.01f, 0.1962f, 0.9732f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^3 ^ ^-3 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.233f, 0.0f], left_rotation: [-0.1128f, -0.0063f, 0.086f, 0.9899f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^3 ^ ^3 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.181f, 0.0f], left_rotation: [0.0172f, -0.0581f, -0.2085f, 0.9761f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-4 ^ ^-2 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.189f, 0.0f], left_rotation: [-0.0732f, -0.111f, -0.2018f, 0.9704f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-4 ^ ^2 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.284f, 0.0f], left_rotation: [0.0889f, -0.111f, -0.1273f, 0.9816f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-2 ^ ^-4 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.252f, 0.0f], left_rotation: [-0.1001f, -0.0306f, -0.0571f, 0.9929f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-2 ^ ^4 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.276f, 0.0f], left_rotation: [0.1536f, -0.1172f, 0.1129f, 0.9746f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^2 ^ ^-4 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.297f, 0.0f], left_rotation: [-0.1145f, -0.0932f, 0.035f, 0.9884f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^2 ^ ^4 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.153f, 0.0f], left_rotation: [0.0468f, 0.0133f, 0.236f, 0.9705f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^4 ^ ^-2 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.23f, 0.0f], left_rotation: [-0.119f, 0.0502f, 0.1636f, 0.978f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^4 ^ ^2 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
scoreboard players set #i.chip weapons.calc 3
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.286f, 0.0f], left_rotation: [0.0313f, 0.0394f, -0.1956f, 0.9794f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-5 ^ ^ align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.184f, 0.0f], left_rotation: [0.0919f, -0.0973f, -0.2465f, 0.9598f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-4 ^ ^-3 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.305f, 0.0f], left_rotation: [-0.0708f, -0.0154f, -0.1944f, 0.9782f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-4 ^ ^3 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^-3 ^ ^-4 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.214f, 0.0f], left_rotation: [-0.1992f, -0.1035f, -0.0986f, 0.9695f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-3 ^ ^4 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.269f, 0.0f], left_rotation: [0.2506f, 0.0513f, 0.0934f, 0.9622f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^ ^ ^-5 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^ ^ ^5 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.223f, 0.0f], left_rotation: [0.1746f, -0.1035f, 0.0909f, 0.975f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^3 ^ ^-4 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.326f, 0.0f], left_rotation: [-0.1153f, -0.0244f, 0.2024f, 0.9722f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^3 ^ ^4 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.285f, 0.0f], left_rotation: [0.0769f, -0.052f, 0.1652f, 0.9819f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^4 ^ ^-3 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^4 ^ ^3 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.208f, 0.0f], left_rotation: [-0.0018f, 0.0064f, 0.1481f, 0.989f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^5 ^ ^ align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^-5 ^ ^-1 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.241f, 0.0f], left_rotation: [-0.1142f, 0.0475f, -0.2385f, 0.9632f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-5 ^ ^1 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.256f, 0.0f], left_rotation: [0.1539f, 0.1252f, -0.0958f, 0.9754f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-1 ^ ^-5 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.187f, 0.0f], left_rotation: [-0.1846f, -0.0675f, -0.1068f, 0.9747f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-1 ^ ^5 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.267f, 0.0f], left_rotation: [0.1611f, 0.0029f, -0.0072f, 0.9869f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^1 ^ ^-5 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.242f, 0.0f], left_rotation: [-0.1997f, 0.051f, -0.0492f, 0.9773f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^1 ^ ^5 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.279f, 0.0f], left_rotation: [0.0951f, 0.1129f, 0.2356f, 0.9606f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^5 ^ ^-1 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^5 ^ ^1 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.304f, 0.0f], left_rotation: [0.023f, -0.0405f, -0.1389f, 0.9892f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-5 ^ ^-2 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^-5 ^ ^2 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.331f, 0.0f], left_rotation: [0.1305f, -0.0827f, -0.1284f, 0.9796f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-2 ^ ^-5 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^-2 ^ ^5 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.211f, 0.0f], left_rotation: [0.1891f, -0.0464f, 0.0934f, 0.9764f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^2 ^ ^-5 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^2 ^ ^5 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.266f, 0.0f], left_rotation: [0.0947f, -0.0469f, 0.137f, 0.9849f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^5 ^ ^-2 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.324f, 0.0f], left_rotation: [-0.0191f, -0.1054f, 0.1904f, 0.9758f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^5 ^ ^2 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^-4 ^ ^-4 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.304f, 0.0f], left_rotation: [-0.1192f, 0.0306f, -0.1639f, 0.9788f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-4 ^ ^4 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.327f, 0.0f], left_rotation: [0.184f, 0.0773f, 0.1861f, 0.962f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^4 ^ ^-4 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.277f, 0.0f], left_rotation: [-0.1846f, -0.0461f, 0.1658f, 0.9676f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^4 ^ ^4 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
scoreboard players set #i.chip weapons.calc 2
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.202f, 0.0f], left_rotation: [0.0941f, 0.0095f, -0.1689f, 0.9811f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-5 ^ ^-3 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.311f, 0.0f], left_rotation: [-0.2088f, -0.0182f, -0.1655f, 0.9637f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-5 ^ ^3 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.304f, 0.0f], left_rotation: [0.2469f, 0.06f, -0.0852f, 0.9634f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-3 ^ ^-5 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^-3 ^ ^5 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.258f, 0.0f], left_rotation: [0.1222f, -0.0466f, 0.0915f, 0.9872f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^3 ^ ^-5 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^3 ^ ^5 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.178f, 0.0f], left_rotation: [0.1434f, 0.0476f, 0.1128f, 0.9821f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^5 ^ ^-3 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.17f, 0.0f], left_rotation: [-0.1376f, -0.0557f, 0.2183f, 0.9645f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^5 ^ ^3 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^-6 ^ ^ align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.163f, 0.0f], left_rotation: [0.1982f, 0.0903f, 0.022f, 0.9757f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^ ^ ^-6 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^ ^ ^6 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.207f, 0.0f], left_rotation: [0.0257f, 0.0916f, 0.1903f, 0.9771f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^6 ^ ^ align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^-6 ^ ^-1 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-6 ^ ^1 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.178f, 0.0f], left_rotation: [0.2309f, -0.0671f, -0.0727f, 0.9679f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-1 ^ ^-6 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.291f, 0.0f], left_rotation: [-0.2602f, -0.0437f, 0.0077f, 0.9645f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-1 ^ ^6 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.188f, 0.0f], left_rotation: [0.2012f, 0.0745f, 0.1224f, 0.969f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^1 ^ ^-6 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^1 ^ ^6 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.16f, 0.0f], left_rotation: [0.0693f, 0.07f, 0.198f, 0.9752f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^6 ^ ^-1 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^6 ^ ^1 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.212f, 0.0f], left_rotation: [-0.024f, -0.084f, -0.2288f, 0.9695f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-6 ^ ^-2 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.241f, 0.0f], left_rotation: [-0.1108f, -0.0264f, -0.1481f, 0.9824f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-6 ^ ^2 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.192f, 0.0f], left_rotation: [0.2459f, 0.0238f, -0.0783f, 0.9658f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-2 ^ ^-6 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^-2 ^ ^6 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.277f, 0.0f], left_rotation: [0.1878f, 0.0607f, 0.1586f, 0.9674f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^2 ^ ^-6 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^2 ^ ^6 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.178f, 0.0f], left_rotation: [-0.0011f, -0.0239f, 0.2139f, 0.9766f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^6 ^ ^-2 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.253f, 0.0f], left_rotation: [0.0154f, -0.109f, 0.1608f, 0.9808f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^6 ^ ^2 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.191f, 0.0f], left_rotation: [0.0777f, 0.115f, -0.1453f, 0.9796f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-5 ^ ^-4 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^-5 ^ ^4 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.198f, 0.0f], left_rotation: [0.1748f, -0.1129f, -0.0515f, 0.9768f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-4 ^ ^-5 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^-4 ^ ^5 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.155f, 0.0f], left_rotation: [0.1658f, -0.0487f, 0.2222f, 0.9596f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^4 ^ ^-5 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.224f, 0.0f], left_rotation: [-0.0832f, -0.0628f, 0.189f, 0.9764f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^4 ^ ^5 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^5 ^ ^-4 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^5 ^ ^4 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-6 ^ ^-3 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-6 ^ ^3 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.166f, 0.0f], left_rotation: [0.2177f, 0.0563f, -0.0446f, 0.9734f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-3 ^ ^-6 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^-3 ^ ^6 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^3 ^ ^-6 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.092f, 0.0f], left_rotation: [-0.2193f, -0.0829f, 0.0858f, 0.9683f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^3 ^ ^6 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.093f, 0.0f], left_rotation: [0.0561f, -0.0809f, 0.2032f, 0.9742f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^6 ^ ^-3 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^6 ^ ^3 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.102f, 0.0f], left_rotation: [0.0161f, -0.1291f, -0.263f, 0.956f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-7 ^ ^ align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^ ^ ^-7 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.18f, 0.0f], left_rotation: [-0.2668f, 0.0661f, 0.064f, 0.9593f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^ ^ ^7 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.109f, 0.0f], left_rotation: [-0.0245f, 0.108f, 0.2359f, 0.9654f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^7 ^ ^ align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.151f, 0.0f], left_rotation: [0.048f, -0.0445f, -0.1999f, 0.9776f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-7 ^ ^-1 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^-7 ^ ^1 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.112f, 0.0f], left_rotation: [0.1378f, -0.0443f, -0.2044f, 0.9681f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-5 ^ ^-5 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^-5 ^ ^5 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-1 ^ ^-7 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.127f, 0.0f], left_rotation: [-0.2093f, 0.0384f, -0.1234f, 0.9693f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-1 ^ ^7 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^1 ^ ^-7 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.176f, 0.0f], left_rotation: [-0.2128f, 0.0778f, 0.0316f, 0.9735f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^1 ^ ^7 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.066f, 0.0f], left_rotation: [0.1216f, -0.1025f, 0.1486f, 0.976f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^5 ^ ^-5 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.058f, 0.0f], left_rotation: [-0.1834f, -0.0029f, 0.1367f, 0.9735f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^5 ^ ^5 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^7 ^ ^-1 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^7 ^ ^1 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
scoreboard players set #i.chip weapons.calc 1
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.038f, 0.0f], left_rotation: [0.158f, 0.1121f, -0.2175f, 0.9566f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-6 ^ ^-4 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.119f, 0.0f], left_rotation: [-0.2066f, -0.0466f, -0.1316f, 0.9684f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-6 ^ ^4 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.151f, 0.0f], left_rotation: [0.2659f, 0.0792f, -0.0508f, 0.9594f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-4 ^ ^-6 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.074f, 0.0f], left_rotation: [-0.147f, 0.0994f, -0.2039f, 0.9628f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-4 ^ ^6 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^4 ^ ^-6 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^4 ^ ^6 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.007f, 0.0f], left_rotation: [0.0635f, 0.018f, 0.2106f, 0.9753f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^6 ^ ^-4 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.102f, 0.0f], left_rotation: [-0.1072f, 0.0612f, 0.1591f, 0.9795f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^6 ^ ^4 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^-7 ^ ^-2 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-7 ^ ^2 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-2 ^ ^-7 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-2 ^ ^7 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.136f, 0.0f], left_rotation: [0.1918f, 0.0734f, 0.112f, 0.9723f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^2 ^ ^-7 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^2 ^ ^7 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^7 ^ ^-2 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^7 ^ ^2 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-7 ^ ^-3 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-7 ^ ^3 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.056f, 0.0f], left_rotation: [0.2745f, 0.1187f, -0.1216f, 0.9465f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-3 ^ ^-7 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, -0.073f, 0.0f], left_rotation: [-0.2553f, -0.0531f, -0.0171f, 0.9652f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-3 ^ ^7 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^3 ^ ^-7 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, -0.047f, 0.0f], left_rotation: [-0.3113f, 0.027f, 0.0344f, 0.9493f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^3 ^ ^7 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, -0.05f, 0.0f], left_rotation: [0.1374f, -0.0394f, 0.2572f, 0.9557f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^7 ^ ^-3 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^7 ^ ^3 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-6 ^ ^-5 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, -0.005f, 0.0f], left_rotation: [-0.2158f, -0.0745f, -0.1021f, 0.9682f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-6 ^ ^5 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, -0.016f, 0.0f], left_rotation: [0.1139f, -0.048f, -0.1702f, 0.9776f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-5 ^ ^-6 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^-5 ^ ^6 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^5 ^ ^-6 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^5 ^ ^6 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, -0.002f, 0.0f], left_rotation: [0.1214f, 0.0261f, 0.1488f, 0.981f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^6 ^ ^-5 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^6 ^ ^5 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-8 ^ ^ align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^ ^ ^-8 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^ ^ ^8 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^8 ^ ^ align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, -0.124f, 0.0f], left_rotation: [-0.0307f, 0.1158f, -0.2034f, 0.9718f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-8 ^ ^-1 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^-8 ^ ^1 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-7 ^ ^-4 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-7 ^ ^4 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-4 ^ ^-7 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-4 ^ ^7 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-1 ^ ^-8 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-1 ^ ^8 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, -0.09f, 0.0f], left_rotation: [0.3153f, -0.0039f, 0.0331f, 0.9484f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^1 ^ ^-8 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^1 ^ ^8 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, -0.134f, 0.0f], left_rotation: [0.2045f, -0.0502f, 0.0898f, 0.9734f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^4 ^ ^-7 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^4 ^ ^7 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^7 ^ ^-4 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^7 ^ ^4 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^8 ^ ^-1 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, -0.032f, 0.0f], left_rotation: [-0.0598f, -0.045f, 0.2996f, 0.9511f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^8 ^ ^1 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^-8 ^ ^-2 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-8 ^ ^2 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-2 ^ ^-8 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, -0.221f, 0.0f], left_rotation: [-0.2966f, 0.054f, -0.0025f, 0.9535f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-2 ^ ^8 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^2 ^ ^-8 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^2 ^ ^8 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^8 ^ ^-2 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^8 ^ ^2 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-6 ^ ^-6 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-6 ^ ^6 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^6 ^ ^-6 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^6 ^ ^6 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-8 ^ ^-3 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-8 ^ ^3 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, -0.17f, 0.0f], left_rotation: [0.2991f, -0.1098f, -0.1019f, 0.9424f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-3 ^ ^-8 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, -0.201f, 0.0f], left_rotation: [-0.2916f, -0.0559f, -0.1594f, 0.9415f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-3 ^ ^8 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^3 ^ ^-8 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^3 ^ ^8 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, -0.269f, 0.0f], left_rotation: [0.0276f, -0.0893f, 0.2227f, 0.9704f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^8 ^ ^-3 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, -0.292f, 0.0f], left_rotation: [-0.0426f, 0.0208f, 0.3187f, 0.9467f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^8 ^ ^3 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^-7 ^ ^-5 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, -0.237f, 0.0f], left_rotation: [-0.2181f, -0.0702f, -0.1383f, 0.9635f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-7 ^ ^5 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^-5 ^ ^-7 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-5 ^ ^7 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^5 ^ ^-7 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^5 ^ ^7 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, -0.176f, 0.0f], left_rotation: [0.1527f, -0.0083f, 0.1848f, 0.9708f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^7 ^ ^-5 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^7 ^ ^5 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-8 ^ ^-4 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, -0.35f, 0.0f], left_rotation: [-0.1322f, 0.0547f, -0.2059f, 0.9681f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-8 ^ ^4 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^-4 ^ ^-8 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, -0.358f, 0.0f], left_rotation: [-0.2282f, 0.0315f, -0.1933f, 0.9537f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-4 ^ ^8 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^4 ^ ^-8 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^4 ^ ^8 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^8 ^ ^-4 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^8 ^ ^4 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-9 ^ ^ align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^ ^ ^-9 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^ ^ ^9 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^9 ^ ^ align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, -0.297f, 0.0f], left_rotation: [0.0738f, 0.1114f, -0.1964f, 0.9714f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-9 ^ ^-1 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^-9 ^ ^1 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-1 ^ ^-9 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-1 ^ ^9 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^1 ^ ^-9 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^1 ^ ^9 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^9 ^ ^-1 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^9 ^ ^1 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-9 ^ ^-2 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-9 ^ ^2 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-7 ^ ^-6 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-7 ^ ^6 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, -0.29f, 0.0f], left_rotation: [0.2216f, -0.1225f, -0.1363f, 0.9578f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-6 ^ ^-7 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^-6 ^ ^7 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, -0.415f, 0.0f], left_rotation: [0.2674f, -0.0599f, -0.1626f, 0.9479f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-2 ^ ^-9 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, -0.31f, 0.0f], left_rotation: [-0.3304f, -0.0332f, -0.0818f, 0.9397f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-2 ^ ^9 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^2 ^ ^-9 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^2 ^ ^9 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^6 ^ ^-7 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, -0.372f, 0.0f], left_rotation: [-0.2518f, 0.0857f, 0.1501f, 0.9522f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^6 ^ ^7 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^7 ^ ^-6 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^7 ^ ^6 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^9 ^ ^-2 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^9 ^ ^2 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
