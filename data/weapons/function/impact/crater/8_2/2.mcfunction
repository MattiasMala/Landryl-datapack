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
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.039f, 0.0f], left_rotation: [0.0721f, -0.0167f, -0.085f, 0.9936f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-2 ^ ^-1 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.03f, 0.0f], left_rotation: [-0.0999f, 0.0127f, -0.1063f, 0.9892f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-2 ^ ^1 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, -0.022f, 0.0f], left_rotation: [0.1505f, -0.0672f, 0.0001f, 0.9863f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-1 ^ ^-2 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.047f, 0.0f], left_rotation: [-0.1885f, 0.0936f, -0.0592f, 0.9758f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-1 ^ ^2 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.058f, 0.0f], left_rotation: [0.1416f, 0.0457f, 0.0683f, 0.9865f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^1 ^ ^-2 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.029f, 0.0f], left_rotation: [-0.0496f, 0.0035f, 0.0738f, 0.996f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^1 ^ ^2 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, -0.087f, 0.0f], left_rotation: [-0.0183f, -0.0479f, 0.1047f, 0.9932f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^2 ^ ^-1 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, -0.038f, 0.0f], left_rotation: [-0.0724f, 0.0926f, 0.1305f, 0.9844f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^2 ^ ^1 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.127f, 0.0f], left_rotation: [0.017f, -0.1124f, -0.1082f, 0.9876f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-2 ^ ^-2 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.106f, 0.0f], left_rotation: [-0.1302f, -0.09f, -0.1539f, 0.9753f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-2 ^ ^2 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.083f, 0.0f], left_rotation: [0.0756f, -0.0122f, 0.0475f, 0.9959f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^2 ^ ^-2 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.011f, 0.0f], left_rotation: [-0.0742f, 0.0725f, 0.1f, 0.9896f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^2 ^ ^2 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
scoreboard players set #i.chip weapons.calc 4
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.107f, 0.0f], left_rotation: [0.0469f, -0.128f, -0.1339f, 0.9816f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-3 ^ ^ align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.105f, 0.0f], left_rotation: [0.111f, -0.0468f, -0.0833f, 0.9892f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^ ^ ^-3 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.07f, 0.0f], left_rotation: [-0.1963f, 0.0492f, -0.0774f, 0.9763f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^ ^ ^3 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.053f, 0.0f], left_rotation: [0.0803f, -0.1032f, 0.2029f, 0.9704f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^3 ^ ^ align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.159f, 0.0f], left_rotation: [0.0613f, -0.0623f, -0.1959f, 0.9767f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-3 ^ ^-1 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.174f, 0.0f], left_rotation: [-0.0167f, 0.1101f, -0.2111f, 0.9711f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-3 ^ ^1 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.215f, 0.0f], left_rotation: [0.172f, 0.0842f, -0.1105f, 0.9752f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-1 ^ ^-3 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.196f, 0.0f], left_rotation: [-0.2071f, -0.0926f, -0.1184f, 0.9667f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-1 ^ ^3 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.127f, 0.0f], left_rotation: [0.1045f, -0.0131f, 0.0091f, 0.9944f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^1 ^ ^-3 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.186f, 0.0f], left_rotation: [-0.178f, 0.0122f, -0.0051f, 0.9839f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^1 ^ ^3 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.167f, 0.0f], left_rotation: [0.0572f, 0.0692f, 0.2102f, 0.9735f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^3 ^ ^-1 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.19f, 0.0f], left_rotation: [-0.0592f, 0.0235f, 0.1825f, 0.9811f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^3 ^ ^1 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.178f, 0.0f], left_rotation: [0.0898f, -0.0057f, -0.0879f, 0.9921f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-3 ^ ^-2 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.215f, 0.0f], left_rotation: [-0.1201f, -0.0263f, -0.2021f, 0.9716f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-3 ^ ^2 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.16f, 0.0f], left_rotation: [0.1521f, -0.003f, -0.03f, 0.9879f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-2 ^ ^-3 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.231f, 0.0f], left_rotation: [-0.188f, -0.1115f, -0.1171f, 0.9688f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-2 ^ ^3 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.184f, 0.0f], left_rotation: [0.1537f, 0.0549f, 0.0123f, 0.9865f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^2 ^ ^-3 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.198f, 0.0f], left_rotation: [-0.1708f, 0.0037f, 0.0905f, 0.9811f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^2 ^ ^3 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.135f, 0.0f], left_rotation: [0.1454f, 0.0302f, 0.1539f, 0.9769f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^3 ^ ^-2 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.217f, 0.0f], left_rotation: [-0.1531f, -0.043f, 0.1829f, 0.9702f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^3 ^ ^2 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^-4 ^ ^ align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.179f, 0.0f], left_rotation: [0.1674f, -0.0974f, -0.0083f, 0.981f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^ ^ ^-4 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^ ^ ^4 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.221f, 0.0f], left_rotation: [-0.0708f, -0.0179f, 0.1501f, 0.986f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^4 ^ ^ align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
scoreboard players set #i.chip weapons.calc 3
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.254f, 0.0f], left_rotation: [-0.0091f, -0.0249f, -0.1594f, 0.9869f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-4 ^ ^-1 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.182f, 0.0f], left_rotation: [-0.1168f, 0.0089f, -0.1688f, 0.9787f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-4 ^ ^1 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.239f, 0.0f], left_rotation: [0.2112f, 0.0454f, -0.0506f, 0.9751f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-1 ^ ^-4 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.29f, 0.0f], left_rotation: [-0.1539f, -0.0086f, 0.0281f, 0.9877f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-1 ^ ^4 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.216f, 0.0f], left_rotation: [0.1463f, -0.0753f, 0.0526f, 0.985f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^1 ^ ^-4 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.224f, 0.0f], left_rotation: [-0.1897f, 0.1029f, -0.0205f, 0.9762f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^1 ^ ^4 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^4 ^ ^-1 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.208f, 0.0f], left_rotation: [-0.0312f, 0.0291f, 0.1954f, 0.9798f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^4 ^ ^1 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.23f, 0.0f], left_rotation: [0.0361f, 0.0808f, -0.1422f, 0.9859f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-3 ^ ^-3 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.275f, 0.0f], left_rotation: [-0.1231f, 0.0631f, -0.1122f, 0.984f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-3 ^ ^3 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^3 ^ ^-3 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.299f, 0.0f], left_rotation: [-0.163f, 0.0068f, 0.1349f, 0.9773f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^3 ^ ^3 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^-4 ^ ^-2 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.178f, 0.0f], left_rotation: [-0.0639f, 0.0375f, -0.1797f, 0.9809f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-4 ^ ^2 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^-2 ^ ^-4 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-2 ^ ^4 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.232f, 0.0f], left_rotation: [0.1189f, 0.0762f, 0.0696f, 0.9875f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^2 ^ ^-4 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.197f, 0.0f], left_rotation: [-0.1946f, 0.1085f, 0.0443f, 0.9739f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^2 ^ ^4 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.218f, 0.0f], left_rotation: [0.0456f, -0.0483f, 0.2236f, 0.9724f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^4 ^ ^-2 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.192f, 0.0f], left_rotation: [-0.0798f, 0.1172f, 0.2381f, 0.9608f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^4 ^ ^2 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.184f, 0.0f], left_rotation: [-0.0509f, 0.0362f, -0.2625f, 0.9629f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-5 ^ ^ align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.21f, 0.0f], left_rotation: [0.2009f, 0.0764f, -0.1674f, 0.9622f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-4 ^ ^-3 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.257f, 0.0f], left_rotation: [-0.1734f, 0.0356f, -0.097f, 0.9794f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-4 ^ ^3 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^-3 ^ ^-4 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-3 ^ ^4 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^ ^ ^-5 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.197f, 0.0f], left_rotation: [-0.1429f, 0.0419f, -0.0834f, 0.9853f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^ ^ ^5 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.25f, 0.0f], left_rotation: [0.1784f, 0.0891f, 0.107f, 0.974f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^3 ^ ^-4 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^3 ^ ^4 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.318f, 0.0f], left_rotation: [0.0934f, -0.0327f, 0.2325f, 0.9675f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^4 ^ ^-3 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.233f, 0.0f], left_rotation: [-0.0995f, 0.0824f, 0.1228f, 0.984f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^4 ^ ^3 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.261f, 0.0f], left_rotation: [0.0513f, 0.0896f, 0.1665f, 0.9806f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^5 ^ ^ align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.244f, 0.0f], left_rotation: [0.0993f, 0.0294f, -0.2243f, 0.969f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-5 ^ ^-1 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^-5 ^ ^1 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.239f, 0.0f], left_rotation: [0.2656f, 0.08f, -0.0644f, 0.9586f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-1 ^ ^-5 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^-1 ^ ^5 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.253f, 0.0f], left_rotation: [0.1861f, 0.0018f, 0.0026f, 0.9825f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^1 ^ ^-5 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.256f, 0.0f], left_rotation: [-0.1941f, 0.0099f, 0.1165f, 0.974f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^1 ^ ^5 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.228f, 0.0f], left_rotation: [0.0843f, -0.0859f, 0.21f, 0.9703f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^5 ^ ^-1 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.179f, 0.0f], left_rotation: [-0.1199f, 0.0152f, 0.1572f, 0.9801f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^5 ^ ^1 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
scoreboard players set #i.chip weapons.calc 2
execute positioned ^-5 ^ ^-2 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-5 ^ ^2 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.183f, 0.0f], left_rotation: [0.1996f, 0.0713f, -0.0378f, 0.9765f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-2 ^ ^-5 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.174f, 0.0f], left_rotation: [-0.226f, 0.0581f, -0.1405f, 0.9622f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-2 ^ ^5 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.239f, 0.0f], left_rotation: [0.2661f, 0.1007f, 0.0709f, 0.956f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^2 ^ ^-5 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.238f, 0.0f], left_rotation: [-0.1844f, -0.0751f, 0.1732f, 0.9646f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^2 ^ ^5 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^5 ^ ^-2 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^5 ^ ^2 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.264f, 0.0f], left_rotation: [0.1933f, 0.0149f, -0.1378f, 0.9713f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-4 ^ ^-4 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.213f, 0.0f], left_rotation: [-0.0712f, -0.1012f, -0.1553f, 0.9801f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-4 ^ ^4 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.22f, 0.0f], left_rotation: [0.1856f, 0.1183f, 0.1056f, 0.9697f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^4 ^ ^-4 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^4 ^ ^4 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-5 ^ ^-3 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-5 ^ ^3 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.206f, 0.0f], left_rotation: [0.1555f, -0.0521f, -0.0526f, 0.9851f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-3 ^ ^-5 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.144f, 0.0f], left_rotation: [-0.1312f, -0.0126f, -0.1245f, 0.9834f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-3 ^ ^5 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^3 ^ ^-5 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.174f, 0.0f], left_rotation: [-0.2266f, -0.1218f, 0.1167f, 0.9593f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^3 ^ ^5 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.245f, 0.0f], left_rotation: [0.1745f, 0.0334f, 0.1575f, 0.9714f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^5 ^ ^-3 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.117f, 0.0f], left_rotation: [-0.1866f, 0.0277f, 0.1587f, 0.9691f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^5 ^ ^3 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^-6 ^ ^ align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^ ^ ^-6 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.126f, 0.0f], left_rotation: [-0.2665f, -0.0448f, 0.0036f, 0.9628f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^ ^ ^6 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^6 ^ ^ align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.097f, 0.0f], left_rotation: [-0.0138f, 0.0874f, -0.2911f, 0.9526f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-6 ^ ^-1 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.175f, 0.0f], left_rotation: [-0.0466f, 0.0217f, -0.2295f, 0.9719f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-6 ^ ^1 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.087f, 0.0f], left_rotation: [0.271f, 0.111f, -0.0745f, 0.9532f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-1 ^ ^-6 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.204f, 0.0f], left_rotation: [-0.2115f, -0.0223f, -0.0035f, 0.9771f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-1 ^ ^6 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.097f, 0.0f], left_rotation: [0.2024f, -0.0265f, -0.0159f, 0.9788f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^1 ^ ^-6 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.08f, 0.0f], left_rotation: [-0.2113f, 0.0989f, 0.0401f, 0.9716f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^1 ^ ^6 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^6 ^ ^-1 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.159f, 0.0f], left_rotation: [-0.0427f, 0.0199f, 0.2382f, 0.9701f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^6 ^ ^1 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
scoreboard players set #i.chip weapons.calc 1
execute positioned ^-6 ^ ^-2 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-6 ^ ^2 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.157f, 0.0f], left_rotation: [0.1677f, -0.1069f, -0.0736f, 0.9772f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-2 ^ ^-6 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^-2 ^ ^6 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^2 ^ ^-6 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.051f, 0.0f], left_rotation: [-0.217f, -0.0088f, 0.0996f, 0.971f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^2 ^ ^6 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.162f, 0.0f], left_rotation: [0.1742f, -0.022f, 0.2494f, 0.9523f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^6 ^ ^-2 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^6 ^ ^2 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-5 ^ ^-4 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.141f, 0.0f], left_rotation: [-0.1441f, 0.0214f, -0.2669f, 0.9527f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-5 ^ ^4 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^-4 ^ ^-5 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-4 ^ ^5 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.151f, 0.0f], left_rotation: [0.1576f, 0.0084f, 0.0893f, 0.9834f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^4 ^ ^-5 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.103f, 0.0f], left_rotation: [-0.1649f, 0.0107f, 0.2062f, 0.9645f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^4 ^ ^5 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.136f, 0.0f], left_rotation: [0.0491f, -0.0372f, 0.1826f, 0.9813f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^5 ^ ^-4 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^5 ^ ^4 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.002f, 0.0f], left_rotation: [0.0868f, -0.0812f, -0.1996f, 0.9726f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-6 ^ ^-3 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.061f, 0.0f], left_rotation: [-0.1012f, -0.0151f, -0.2361f, 0.9663f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-6 ^ ^3 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^-3 ^ ^-6 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-3 ^ ^6 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^3 ^ ^-6 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^3 ^ ^6 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^6 ^ ^-3 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^6 ^ ^3 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-7 ^ ^ align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, -0.077f, 0.0f], left_rotation: [0.2777f, -0.051f, -0.0458f, 0.9582f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^ ^ ^-7 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, -0.105f, 0.0f], left_rotation: [-0.197f, 0.0062f, 0.0759f, 0.9774f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^ ^ ^7 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^7 ^ ^ align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, -0.041f, 0.0f], left_rotation: [0.0203f, -0.1116f, -0.2574f, 0.9596f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-7 ^ ^-1 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^-7 ^ ^1 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-5 ^ ^-5 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, -0.028f, 0.0f], left_rotation: [-0.1921f, -0.1054f, -0.2528f, 0.9424f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-5 ^ ^5 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, -0.01f, 0.0f], left_rotation: [0.3046f, 0.0015f, -0.0746f, 0.9496f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-1 ^ ^-7 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^-1 ^ ^7 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^1 ^ ^-7 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, -0.123f, 0.0f], left_rotation: [-0.2586f, 0.0255f, -0.0521f, 0.9642f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^1 ^ ^7 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^5 ^ ^-5 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^5 ^ ^5 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^7 ^ ^-1 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^7 ^ ^1 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-6 ^ ^-4 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-6 ^ ^4 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-4 ^ ^-6 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-4 ^ ^6 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^4 ^ ^-6 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^4 ^ ^6 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^6 ^ ^-4 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^6 ^ ^4 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-7 ^ ^-2 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-7 ^ ^2 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-2 ^ ^-7 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, -0.213f, 0.0f], left_rotation: [-0.2707f, 0.0057f, -0.1142f, 0.9558f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-2 ^ ^7 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, -0.083f, 0.0f], left_rotation: [0.2412f, -0.0292f, 0.1247f, 0.962f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^2 ^ ^-7 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, -0.168f, 0.0f], left_rotation: [-0.2008f, 0.0155f, 0.0021f, 0.9795f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^2 ^ ^7 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^7 ^ ^-2 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^7 ^ ^2 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-7 ^ ^-3 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-7 ^ ^3 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-3 ^ ^-7 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, -0.218f, 0.0f], left_rotation: [-0.1522f, 0.0622f, -0.1617f, 0.9731f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-3 ^ ^7 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^3 ^ ^-7 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^3 ^ ^7 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^7 ^ ^-3 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^7 ^ ^3 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, -0.324f, 0.0f], left_rotation: [0.1749f, 0.0332f, -0.268f, 0.9468f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-6 ^ ^-5 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^-6 ^ ^5 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-5 ^ ^-6 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-5 ^ ^6 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^5 ^ ^-6 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^5 ^ ^6 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, -0.288f, 0.0f], left_rotation: [0.1684f, 0.0651f, 0.2117f, 0.9605f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^6 ^ ^-5 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^6 ^ ^5 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-8 ^ ^ align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^ ^ ^-8 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^ ^ ^8 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^8 ^ ^ align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, -0.386f, 0.0f], left_rotation: [0.0519f, 0.0318f, -0.2575f, 0.9644f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-8 ^ ^-1 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^-8 ^ ^1 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, -0.42f, 0.0f], left_rotation: [0.0883f, 0.0665f, -0.2582f, 0.9597f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-7 ^ ^-4 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, -0.374f, 0.0f], left_rotation: [-0.1216f, 0.0759f, -0.241f, 0.9599f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-7 ^ ^4 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^-4 ^ ^-7 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-4 ^ ^7 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-1 ^ ^-8 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-1 ^ ^8 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^1 ^ ^-8 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^1 ^ ^8 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^4 ^ ^-7 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^4 ^ ^7 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, -0.394f, 0.0f], left_rotation: [0.1192f, 0.1144f, 0.2662f, 0.9497f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^7 ^ ^-4 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, -0.345f, 0.0f], left_rotation: [-0.0825f, 0.006f, 0.1966f, 0.977f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^7 ^ ^4 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^8 ^ ^-1 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, -0.314f, 0.0f], left_rotation: [0.0149f, 0.1186f, 0.2205f, 0.968f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^8 ^ ^1 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^-8 ^ ^-2 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-8 ^ ^2 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-2 ^ ^-8 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, -0.407f, 0.0f], left_rotation: [-0.2902f, 0.0782f, -0.0342f, 0.9531f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-2 ^ ^8 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^2 ^ ^-8 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, -0.299f, 0.0f], left_rotation: [-0.2736f, 0.0687f, 0.0593f, 0.9576f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^2 ^ ^8 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^8 ^ ^-2 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^8 ^ ^2 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
