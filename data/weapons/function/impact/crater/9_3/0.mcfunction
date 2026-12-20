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
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.103f, 0.0f], left_rotation: [0.075f, 0.0833f, -0.1288f, 0.9853f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-3 ^ ^-1 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.064f, 0.0f], left_rotation: [-0.113f, -0.0983f, -0.1175f, 0.9817f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-3 ^ ^1 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.037f, 0.0f], left_rotation: [0.0931f, -0.0741f, -0.0413f, 0.992f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-1 ^ ^-3 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.131f, 0.0f], left_rotation: [-0.1611f, -0.0952f, 0.0044f, 0.9823f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-1 ^ ^3 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.038f, 0.0f], left_rotation: [0.1791f, 0.0612f, 0.0555f, 0.9804f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^1 ^ ^-3 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.086f, 0.0f], left_rotation: [-0.1f, 0.0444f, 0.074f, 0.9912f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^1 ^ ^3 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.046f, 0.0f], left_rotation: [0.0066f, -0.0033f, 0.1836f, 0.983f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^3 ^ ^-1 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.129f, 0.0f], left_rotation: [-0.0572f, 0.1222f, 0.2007f, 0.9703f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^3 ^ ^1 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
scoreboard players set #i.chip weapons.calc 4
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.074f, 0.0f], left_rotation: [0.1559f, 0.0643f, -0.0965f, 0.9809f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-3 ^ ^-2 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.179f, 0.0f], left_rotation: [-0.0267f, -0.0481f, -0.1183f, 0.9915f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-3 ^ ^2 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.152f, 0.0f], left_rotation: [0.1706f, 0.003f, -0.1341f, 0.9762f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-2 ^ ^-3 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.133f, 0.0f], left_rotation: [-0.1727f, -0.058f, -0.1408f, 0.9731f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-2 ^ ^3 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.197f, 0.0f], left_rotation: [0.2093f, -0.0536f, 0.1008f, 0.9712f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^2 ^ ^-3 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.096f, 0.0f], left_rotation: [-0.1842f, 0.0703f, 0.0416f, 0.9795f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^2 ^ ^3 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.179f, 0.0f], left_rotation: [0.1767f, -0.0772f, 0.1084f, 0.9752f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^3 ^ ^-2 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.183f, 0.0f], left_rotation: [-0.1162f, -0.0648f, 0.1909f, 0.9726f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^3 ^ ^2 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.123f, 0.0f], left_rotation: [-0.0466f, -0.1033f, -0.2294f, 0.9667f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-4 ^ ^ align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.251f, 0.0f], left_rotation: [0.1946f, 0.0328f, -0.032f, 0.9798f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^ ^ ^-4 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.169f, 0.0f], left_rotation: [-0.2063f, 0.065f, -0.0576f, 0.9746f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^ ^ ^4 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.176f, 0.0f], left_rotation: [-0.0622f, 0.0973f, 0.1056f, 0.9877f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^4 ^ ^ align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.138f, 0.0f], left_rotation: [0.0109f, -0.0756f, -0.1613f, 0.9839f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-4 ^ ^-1 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.194f, 0.0f], left_rotation: [-0.1267f, -0.0687f, -0.1804f, 0.973f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-4 ^ ^1 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.191f, 0.0f], left_rotation: [0.196f, -0.0684f, -0.017f, 0.9781f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-1 ^ ^-4 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.218f, 0.0f], left_rotation: [-0.2339f, -0.0209f, -0.0584f, 0.9703f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-1 ^ ^4 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.267f, 0.0f], left_rotation: [0.1656f, 0.1234f, 0.0422f, 0.9775f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^1 ^ ^-4 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.271f, 0.0f], left_rotation: [-0.2122f, -0.0062f, 0.0629f, 0.9752f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^1 ^ ^4 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.231f, 0.0f], left_rotation: [0.0332f, 0.082f, 0.233f, 0.9684f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^4 ^ ^-1 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.189f, 0.0f], left_rotation: [-0.07f, 0.1149f, 0.2165f, 0.967f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^4 ^ ^1 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.14f, 0.0f], left_rotation: [0.0952f, 0.1194f, -0.1831f, 0.9712f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-3 ^ ^-3 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.172f, 0.0f], left_rotation: [-0.1371f, -0.0821f, -0.1856f, 0.9696f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-3 ^ ^3 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.209f, 0.0f], left_rotation: [0.1111f, 0.0593f, 0.1238f, 0.9843f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^3 ^ ^-3 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.25f, 0.0f], left_rotation: [-0.097f, -0.1125f, 0.1714f, 0.9739f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^3 ^ ^3 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.258f, 0.0f], left_rotation: [0.1331f, 0.0688f, -0.1402f, 0.9787f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-4 ^ ^-2 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.233f, 0.0f], left_rotation: [-0.1165f, -0.0428f, -0.0864f, 0.9885f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-4 ^ ^2 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.238f, 0.0f], left_rotation: [0.1414f, 0.0899f, -0.144f, 0.9753f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-2 ^ ^-4 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.215f, 0.0f], left_rotation: [-0.1858f, -0.0299f, 0.008f, 0.9821f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-2 ^ ^4 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.232f, 0.0f], left_rotation: [0.1366f, -0.1101f, 0.1022f, 0.9792f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^2 ^ ^-4 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.213f, 0.0f], left_rotation: [-0.1624f, -0.0949f, 0.0249f, 0.9818f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^2 ^ ^4 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.204f, 0.0f], left_rotation: [0.1171f, -0.0607f, 0.0914f, 0.987f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^4 ^ ^-2 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.241f, 0.0f], left_rotation: [-0.1277f, -0.071f, 0.1431f, 0.9789f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^4 ^ ^2 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
scoreboard players set #i.chip weapons.calc 3
execute positioned ^-5 ^ ^ align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.227f, 0.0f], left_rotation: [0.0523f, -0.0292f, -0.1691f, 0.9838f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-4 ^ ^-3 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.302f, 0.0f], left_rotation: [-0.0455f, -0.0891f, -0.1613f, 0.9818f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-4 ^ ^3 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.302f, 0.0f], left_rotation: [0.2215f, 0.0938f, -0.1072f, 0.9647f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-3 ^ ^-4 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^-3 ^ ^4 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.202f, 0.0f], left_rotation: [0.256f, -0.0951f, 0.0069f, 0.962f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^ ^ ^-5 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.276f, 0.0f], left_rotation: [-0.2017f, -0.0688f, 0.0307f, 0.9766f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^ ^ ^5 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^3 ^ ^-4 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^3 ^ ^4 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.275f, 0.0f], left_rotation: [0.1139f, -0.031f, 0.1175f, 0.986f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^4 ^ ^-3 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.286f, 0.0f], left_rotation: [-0.2125f, 0.1017f, 0.1249f, 0.9638f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^4 ^ ^3 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^5 ^ ^ align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-5 ^ ^-1 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.223f, 0.0f], left_rotation: [-0.0536f, 0.0118f, -0.2309f, 0.9714f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-5 ^ ^1 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.278f, 0.0f], left_rotation: [0.1729f, 0.0206f, -0.0432f, 0.9838f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-1 ^ ^-5 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.183f, 0.0f], left_rotation: [-0.2163f, 0.1082f, -0.0934f, 0.9658f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-1 ^ ^5 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.252f, 0.0f], left_rotation: [0.1543f, -0.0886f, -0.0463f, 0.983f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^1 ^ ^-5 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.246f, 0.0f], left_rotation: [-0.1619f, -0.0894f, -0.0025f, 0.9827f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^1 ^ ^5 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.31f, 0.0f], left_rotation: [0.104f, -0.0358f, 0.1734f, 0.9787f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^5 ^ ^-1 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.31f, 0.0f], left_rotation: [-0.1536f, 0.0883f, 0.2198f, 0.9593f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^5 ^ ^1 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^-5 ^ ^-2 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.284f, 0.0f], left_rotation: [-0.1525f, 0.0591f, -0.1943f, 0.9672f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-5 ^ ^2 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.334f, 0.0f], left_rotation: [0.2011f, -0.0102f, -0.0654f, 0.9773f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-2 ^ ^-5 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^-2 ^ ^5 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.307f, 0.0f], left_rotation: [0.2128f, -0.0789f, 0.025f, 0.9736f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^2 ^ ^-5 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.197f, 0.0f], left_rotation: [-0.1996f, -0.0971f, 0.0209f, 0.9748f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^2 ^ ^5 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.313f, 0.0f], left_rotation: [0.0269f, 0.0576f, 0.1414f, 0.9879f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^5 ^ ^-2 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.253f, 0.0f], left_rotation: [-0.0887f, 0.1129f, 0.1349f, 0.9804f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^5 ^ ^2 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^-4 ^ ^-4 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-4 ^ ^4 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^4 ^ ^-4 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.182f, 0.0f], left_rotation: [-0.2109f, -0.0926f, 0.118f, 0.9659f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^4 ^ ^4 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
scoreboard players set #i.chip weapons.calc 2
execute positioned ^-5 ^ ^-3 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.225f, 0.0f], left_rotation: [-0.089f, 0.1152f, -0.2264f, 0.9631f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-5 ^ ^3 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.274f, 0.0f], left_rotation: [0.1754f, 0.0887f, -0.1276f, 0.9722f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-3 ^ ^-5 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.17f, 0.0f], left_rotation: [-0.2504f, -0.0052f, -0.0473f, 0.967f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-3 ^ ^5 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.221f, 0.0f], left_rotation: [0.1698f, -0.0021f, 0.0467f, 0.9844f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^3 ^ ^-5 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.276f, 0.0f], left_rotation: [-0.1786f, -0.0057f, 0.112f, 0.9775f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^3 ^ ^5 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^5 ^ ^-3 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.297f, 0.0f], left_rotation: [-0.1312f, 0.0387f, 0.1646f, 0.9768f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^5 ^ ^3 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.162f, 0.0f], left_rotation: [-0.0262f, 0.0205f, -0.2211f, 0.9747f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-6 ^ ^ align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.262f, 0.0f], left_rotation: [0.2619f, 0.1227f, -0.0268f, 0.9569f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^ ^ ^-6 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.265f, 0.0f], left_rotation: [-0.2187f, 0.0021f, -0.0514f, 0.9744f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^ ^ ^6 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.17f, 0.0f], left_rotation: [-0.0301f, -0.04f, 0.2122f, 0.9759f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^6 ^ ^ align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.161f, 0.0f], left_rotation: [0.0799f, -0.0941f, -0.2091f, 0.9701f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-6 ^ ^-1 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^-6 ^ ^1 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-1 ^ ^-6 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.249f, 0.0f], left_rotation: [-0.2183f, 0.0498f, -0.0245f, 0.9743f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-1 ^ ^6 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.155f, 0.0f], left_rotation: [0.1715f, 0.1012f, -0.0128f, 0.9799f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^1 ^ ^-6 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^1 ^ ^6 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^6 ^ ^-1 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.197f, 0.0f], left_rotation: [0.0255f, 0.0677f, 0.1604f, 0.9844f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^6 ^ ^1 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^-6 ^ ^-2 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.179f, 0.0f], left_rotation: [-0.1002f, 0.0898f, -0.1588f, 0.9781f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-6 ^ ^2 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.193f, 0.0f], left_rotation: [0.223f, 0.1092f, -0.1214f, 0.961f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-2 ^ ^-6 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^-2 ^ ^6 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.283f, 0.0f], left_rotation: [0.1812f, 0.0874f, 0.0904f, 0.9754f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^2 ^ ^-6 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.259f, 0.0f], left_rotation: [-0.1614f, -0.0867f, 0.0571f, 0.9814f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^2 ^ ^6 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^6 ^ ^-2 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.284f, 0.0f], left_rotation: [-0.0182f, 0.1088f, 0.1929f, 0.975f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^6 ^ ^2 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.207f, 0.0f], left_rotation: [0.1359f, -0.077f, -0.1066f, 0.982f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-5 ^ ^-4 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.216f, 0.0f], left_rotation: [-0.1394f, 0.1297f, -0.0938f, 0.9772f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-5 ^ ^4 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^-4 ^ ^-5 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-4 ^ ^5 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.218f, 0.0f], left_rotation: [0.2269f, 0.1318f, 0.1416f, 0.9545f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^4 ^ ^-5 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.189f, 0.0f], left_rotation: [-0.2093f, 0.0476f, 0.1049f, 0.971f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^4 ^ ^5 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^5 ^ ^-4 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^5 ^ ^4 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.115f, 0.0f], left_rotation: [0.1108f, 0.0116f, -0.2228f, 0.9685f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-6 ^ ^-3 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^-6 ^ ^3 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-3 ^ ^-6 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-3 ^ ^6 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.183f, 0.0f], left_rotation: [0.1421f, 0.0671f, 0.137f, 0.978f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^3 ^ ^-6 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.171f, 0.0f], left_rotation: [-0.1737f, 0.0853f, 0.117f, 0.9741f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^3 ^ ^6 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.099f, 0.0f], left_rotation: [0.1669f, -0.0472f, 0.2057f, 0.9631f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^6 ^ ^-3 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.149f, 0.0f], left_rotation: [-0.1121f, 0.0883f, 0.2407f, 0.96f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^6 ^ ^3 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.195f, 0.0f], left_rotation: [-0.0605f, 0.0095f, -0.2976f, 0.9527f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-7 ^ ^ align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^ ^ ^-7 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.135f, 0.0f], left_rotation: [-0.2192f, 0.1027f, -0.0896f, 0.9661f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^ ^ ^7 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^7 ^ ^ align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-7 ^ ^-1 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-7 ^ ^1 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-5 ^ ^-5 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-5 ^ ^5 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-1 ^ ^-7 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-1 ^ ^7 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^1 ^ ^-7 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.054f, 0.0f], left_rotation: [-0.2084f, -0.0406f, 0.1043f, 0.9716f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^1 ^ ^7 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^5 ^ ^-5 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^5 ^ ^5 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^7 ^ ^-1 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.111f, 0.0f], left_rotation: [-0.0327f, 0.0624f, 0.2424f, 0.9676f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^7 ^ ^1 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
scoreboard players set #i.chip weapons.calc 1
execute positioned ^-6 ^ ^-4 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.129f, 0.0f], left_rotation: [-0.1778f, 0.1024f, -0.1847f, 0.9611f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-6 ^ ^4 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^-4 ^ ^-6 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-4 ^ ^6 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.141f, 0.0f], left_rotation: [0.0948f, 0.0892f, 0.1719f, 0.9765f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^4 ^ ^-6 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.009f, 0.0f], left_rotation: [-0.1471f, 0.012f, 0.1713f, 0.9741f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^4 ^ ^6 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.009f, 0.0f], left_rotation: [0.1171f, 0.0448f, 0.1865f, 0.9744f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^6 ^ ^-4 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^6 ^ ^4 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-7 ^ ^-2 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.058f, 0.0f], left_rotation: [-0.1113f, 0.0125f, -0.2603f, 0.959f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-7 ^ ^2 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.134f, 0.0f], left_rotation: [0.2091f, -0.0114f, -0.0572f, 0.9761f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-2 ^ ^-7 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.13f, 0.0f], left_rotation: [-0.2589f, 0.0714f, -0.0704f, 0.9607f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-2 ^ ^7 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^2 ^ ^-7 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.024f, 0.0f], left_rotation: [-0.2325f, -0.0429f, 0.0519f, 0.9703f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^2 ^ ^7 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.128f, 0.0f], left_rotation: [0.1037f, 0.1267f, 0.2473f, 0.955f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^7 ^ ^-2 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.135f, 0.0f], left_rotation: [-0.0011f, -0.0139f, 0.2519f, 0.9676f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^7 ^ ^2 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^-7 ^ ^-3 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, -0.015f, 0.0f], left_rotation: [-0.1377f, -0.0501f, -0.2388f, 0.96f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-7 ^ ^3 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^-3 ^ ^-7 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-3 ^ ^7 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^3 ^ ^-7 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^3 ^ ^7 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, -0.051f, 0.0f], left_rotation: [0.0849f, -0.0828f, 0.2909f, 0.9494f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^7 ^ ^-3 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^7 ^ ^3 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-6 ^ ^-5 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, -0.076f, 0.0f], left_rotation: [-0.1131f, 0.0935f, -0.1967f, 0.9694f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-6 ^ ^5 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^-5 ^ ^-6 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.026f, 0.0f], left_rotation: [-0.2208f, 0.0592f, -0.1879f, 0.9552f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-5 ^ ^6 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^5 ^ ^-6 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, -0.062f, 0.0f], left_rotation: [-0.1684f, 0.0014f, 0.2297f, 0.9586f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^5 ^ ^6 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^6 ^ ^-5 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^6 ^ ^5 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-8 ^ ^ align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^ ^ ^-8 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, -0.064f, 0.0f], left_rotation: [-0.2166f, -0.0759f, 0.0503f, 0.972f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^ ^ ^8 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^8 ^ ^ align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-8 ^ ^-1 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-8 ^ ^1 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-7 ^ ^-4 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-7 ^ ^4 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, -0.053f, 0.0f], left_rotation: [0.2702f, -0.1226f, -0.1401f, 0.9446f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-4 ^ ^-7 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^-4 ^ ^7 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-1 ^ ^-8 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-1 ^ ^8 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, -0.063f, 0.0f], left_rotation: [0.2167f, 0.0367f, -0.048f, 0.9744f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^1 ^ ^-8 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^1 ^ ^8 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^4 ^ ^-7 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, -0.143f, 0.0f], left_rotation: [-0.2178f, 0.0431f, 0.186f, 0.9571f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^4 ^ ^7 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^7 ^ ^-4 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^7 ^ ^4 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, -0.056f, 0.0f], left_rotation: [-0.0338f, 0.0274f, 0.1918f, 0.9805f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^8 ^ ^-1 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^8 ^ ^1 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-8 ^ ^-2 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-8 ^ ^2 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, -0.112f, 0.0f], left_rotation: [0.283f, -0.0153f, -0.0123f, 0.9589f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-2 ^ ^-8 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^-2 ^ ^8 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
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
execute positioned ^-3 ^ ^-8 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-3 ^ ^8 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^3 ^ ^-8 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^3 ^ ^8 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^8 ^ ^-3 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^8 ^ ^3 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-7 ^ ^-5 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-7 ^ ^5 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, -0.223f, 0.0f], left_rotation: [0.2523f, -0.1174f, -0.1119f, 0.954f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-5 ^ ^-7 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^-5 ^ ^7 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, -0.232f, 0.0f], left_rotation: [0.1159f, 0.0747f, 0.1975f, 0.9705f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^5 ^ ^-7 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^5 ^ ^7 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, -0.211f, 0.0f], left_rotation: [0.1295f, -0.0992f, 0.2146f, 0.963f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^7 ^ ^-5 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^7 ^ ^5 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-8 ^ ^-4 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, -0.35f, 0.0f], left_rotation: [-0.1744f, -0.0814f, -0.2157f, 0.9573f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-8 ^ ^4 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^-4 ^ ^-8 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-4 ^ ^8 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^4 ^ ^-8 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^4 ^ ^8 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^8 ^ ^-4 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^8 ^ ^4 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, -0.324f, 0.0f], left_rotation: [-0.0682f, -0.0339f, -0.2839f, 0.9558f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-9 ^ ^ align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^ ^ ^-9 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^ ^ ^9 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^9 ^ ^ align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, -0.337f, 0.0f], left_rotation: [0.1052f, 0.0412f, -0.2553f, 0.9603f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-9 ^ ^-1 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^-9 ^ ^1 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-1 ^ ^-9 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-1 ^ ^9 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^1 ^ ^-9 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^1 ^ ^9 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^9 ^ ^-1 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^9 ^ ^1 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, -0.408f, 0.0f], left_rotation: [0.0254f, -0.1042f, -0.2325f, 0.9667f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-9 ^ ^-2 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^-9 ^ ^2 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, -0.315f, 0.0f], left_rotation: [0.2622f, 0.0399f, -0.1901f, 0.9452f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-7 ^ ^-6 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^-7 ^ ^6 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-6 ^ ^-7 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-6 ^ ^7 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-2 ^ ^-9 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-2 ^ ^9 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^2 ^ ^-9 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^2 ^ ^9 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^6 ^ ^-7 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, -0.404f, 0.0f], left_rotation: [-0.2665f, -0.0789f, 0.1496f, 0.9489f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^6 ^ ^7 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, -0.382f, 0.0f], left_rotation: [0.1655f, 0.0491f, 0.2971f, 0.9391f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^7 ^ ^-6 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^7 ^ ^6 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^9 ^ ^-2 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^9 ^ ^2 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
