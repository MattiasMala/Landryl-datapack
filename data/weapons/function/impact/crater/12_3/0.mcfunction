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
scoreboard players set #i.chip weapons.calc 5
execute positioned ^-2 ^ ^-2 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-2 ^ ^2 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^2 ^ ^-2 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^2 ^ ^2 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-3 ^ ^ align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^ ^ ^-3 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^ ^ ^3 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^3 ^ ^ align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.026f, 0.0f], left_rotation: [0.0138f, -0.0772f, -0.1082f, 0.991f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-3 ^ ^-1 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, -0.076f, 0.0f], left_rotation: [-0.0528f, 0.0746f, -0.1708f, 0.9811f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-3 ^ ^1 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, -0.113f, 0.0f], left_rotation: [0.1092f, -0.0684f, 0.0165f, 0.9915f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-1 ^ ^-3 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, -0.065f, 0.0f], left_rotation: [-0.1098f, 0.0685f, -0.0247f, 0.9913f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-1 ^ ^3 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, -0.04f, 0.0f], left_rotation: [0.1738f, -0.0741f, 0.0236f, 0.9817f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^1 ^ ^-3 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.047f, 0.0f], left_rotation: [-0.1503f, -0.068f, 0.1254f, 0.9783f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^1 ^ ^3 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, -0.07f, 0.0f], left_rotation: [0.0013f, -0.0931f, 0.1876f, 0.9778f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^3 ^ ^-1 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, -0.078f, 0.0f], left_rotation: [0.0368f, -0.0789f, 0.1726f, 0.9811f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^3 ^ ^1 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.097f, 0.0f], left_rotation: [0.131f, -0.0379f, -0.0885f, 0.9867f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-3 ^ ^-2 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.075f, 0.0f], left_rotation: [-0.0469f, -0.1141f, -0.077f, 0.9894f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-3 ^ ^2 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, -0.044f, 0.0f], left_rotation: [0.1297f, -0.0558f, -0.123f, 0.9823f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-2 ^ ^-3 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, -0.026f, 0.0f], left_rotation: [-0.0732f, -0.0094f, -0.0496f, 0.996f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-2 ^ ^3 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, -0.059f, 0.0f], left_rotation: [0.2187f, -0.0147f, 0.0456f, 0.9746f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^2 ^ ^-3 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, -0.03f, 0.0f], left_rotation: [-0.0433f, 0.0572f, 0.0814f, 0.9941f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^2 ^ ^3 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, -0.055f, 0.0f], left_rotation: [0.1055f, -0.0078f, 0.1834f, 0.9773f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^3 ^ ^-2 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, -0.051f, 0.0f], left_rotation: [-0.0985f, 0.0079f, 0.1497f, 0.9838f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^3 ^ ^2 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.132f, 0.0f], left_rotation: [0.0038f, 0.0551f, -0.2097f, 0.9762f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-4 ^ ^ align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.065f, 0.0f], left_rotation: [0.1888f, 0.0184f, -0.0786f, 0.9787f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^ ^ ^-4 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.009f, 0.0f], left_rotation: [-0.1012f, -0.0491f, 0.0751f, 0.9908f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^ ^ ^4 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.046f, 0.0f], left_rotation: [0.071f, 0.0748f, 0.202f, 0.9739f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^4 ^ ^ align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.101f, 0.0f], left_rotation: [0.0958f, -0.0397f, -0.1203f, 0.9873f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-4 ^ ^-1 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.156f, 0.0f], left_rotation: [-0.0691f, -0.0427f, -0.2061f, 0.9752f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-4 ^ ^1 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.133f, 0.0f], left_rotation: [0.1017f, 0.0217f, -0.0102f, 0.9945f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-1 ^ ^-4 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.049f, 0.0f], left_rotation: [-0.1098f, -0.0442f, -0.0584f, 0.9912f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-1 ^ ^4 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.141f, 0.0f], left_rotation: [0.1472f, -0.0384f, 0.1165f, 0.9815f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^1 ^ ^-4 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.152f, 0.0f], left_rotation: [-0.1198f, 0.0526f, -0.0399f, 0.9906f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^1 ^ ^4 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, -0.001f, 0.0f], left_rotation: [-0.0344f, -0.0989f, 0.1012f, 0.9893f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^4 ^ ^-1 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.091f, 0.0f], left_rotation: [-0.061f, -0.1192f, 0.174f, 0.9756f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^4 ^ ^1 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.078f, 0.0f], left_rotation: [0.1533f, -0.0361f, -0.0421f, 0.9866f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-3 ^ ^-3 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.027f, 0.0f], left_rotation: [-0.1147f, -0.0186f, -0.0743f, 0.9904f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-3 ^ ^3 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.104f, 0.0f], left_rotation: [0.0375f, 0.0096f, 0.0963f, 0.9946f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^3 ^ ^-3 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.062f, 0.0f], left_rotation: [-0.1186f, 0.1114f, -0.002f, 0.9867f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^3 ^ ^3 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
scoreboard players set #i.chip weapons.calc 4
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.048f, 0.0f], left_rotation: [0.1608f, -0.0316f, -0.1571f, 0.9739f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-4 ^ ^-2 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.052f, 0.0f], left_rotation: [-0.0868f, -0.0636f, -0.0551f, 0.9927f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-4 ^ ^2 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.079f, 0.0f], left_rotation: [0.1021f, 0.0794f, -0.0517f, 0.9903f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-2 ^ ^-4 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.103f, 0.0f], left_rotation: [-0.0724f, -0.0783f, -0.0751f, 0.9915f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-2 ^ ^4 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.136f, 0.0f], left_rotation: [0.1814f, -0.019f, 0.0579f, 0.9815f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^2 ^ ^-4 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.048f, 0.0f], left_rotation: [-0.1458f, -0.0664f, 0.1396f, 0.9772f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^2 ^ ^4 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.044f, 0.0f], left_rotation: [0.0512f, 0.1228f, 0.0904f, 0.987f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^4 ^ ^-2 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.094f, 0.0f], left_rotation: [-0.0037f, -0.0621f, 0.1622f, 0.9848f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^4 ^ ^2 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.241f, 0.0f], left_rotation: [-0.0121f, 0.066f, -0.1442f, 0.9873f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-5 ^ ^ align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.229f, 0.0f], left_rotation: [0.0381f, -0.0785f, -0.1371f, 0.9867f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-4 ^ ^-3 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.188f, 0.0f], left_rotation: [-0.088f, -0.0184f, -0.0582f, 0.9942f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-4 ^ ^3 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.199f, 0.0f], left_rotation: [0.1177f, -0.0535f, -0.0858f, 0.9879f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-3 ^ ^-4 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.094f, 0.0f], left_rotation: [-0.0843f, -0.0229f, -0.0582f, 0.9945f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-3 ^ ^4 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.213f, 0.0f], left_rotation: [0.1865f, -0.0214f, -0.055f, 0.9807f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^ ^ ^-5 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.201f, 0.0f], left_rotation: [-0.2123f, 0.0999f, -0.0144f, 0.972f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^ ^ ^5 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.192f, 0.0f], left_rotation: [0.0879f, 0.0938f, 0.1975f, 0.9718f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^3 ^ ^-4 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.194f, 0.0f], left_rotation: [-0.087f, -0.0161f, 0.0523f, 0.9947f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^3 ^ ^4 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.184f, 0.0f], left_rotation: [0.0881f, -0.1267f, 0.1659f, 0.974f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^4 ^ ^-3 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.148f, 0.0f], left_rotation: [-0.068f, 0.0697f, 0.0706f, 0.9927f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^4 ^ ^3 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.144f, 0.0f], left_rotation: [0.0593f, 0.0834f, 0.125f, 0.9869f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^5 ^ ^ align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.209f, 0.0f], left_rotation: [-0.0292f, -0.0465f, -0.1398f, 0.9887f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-5 ^ ^-1 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.16f, 0.0f], left_rotation: [-0.0173f, 0.0199f, -0.2263f, 0.9737f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-5 ^ ^1 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.242f, 0.0f], left_rotation: [0.2175f, 0.0634f, -0.0954f, 0.9693f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-1 ^ ^-5 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.181f, 0.0f], left_rotation: [-0.1374f, 0.0881f, -0.117f, 0.9796f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-1 ^ ^5 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.149f, 0.0f], left_rotation: [0.1881f, 0.0313f, 0.1039f, 0.9761f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^1 ^ ^-5 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.135f, 0.0f], left_rotation: [-0.1917f, 0.0151f, 0.0759f, 0.9784f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^1 ^ ^5 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.206f, 0.0f], left_rotation: [0.11f, 0.076f, 0.1926f, 0.9721f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^5 ^ ^-1 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.114f, 0.0f], left_rotation: [0.0257f, -0.022f, 0.1661f, 0.9855f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^5 ^ ^1 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.152f, 0.0f], left_rotation: [-0.0094f, 0.0472f, -0.1857f, 0.9814f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-5 ^ ^-2 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.223f, 0.0f], left_rotation: [-0.0907f, 0.0838f, -0.1241f, 0.9846f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-5 ^ ^2 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.118f, 0.0f], left_rotation: [0.2084f, 0.0931f, -0.0448f, 0.9726f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-2 ^ ^-5 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.13f, 0.0f], left_rotation: [-0.1597f, 0.088f, -0.0985f, 0.9783f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-2 ^ ^5 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.153f, 0.0f], left_rotation: [0.1269f, 0.0823f, 0.0097f, 0.9884f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^2 ^ ^-5 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.197f, 0.0f], left_rotation: [-0.1445f, 0.1019f, 0.0263f, 0.9839f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^2 ^ ^5 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.16f, 0.0f], left_rotation: [0.0309f, 0.1121f, 0.1386f, 0.9835f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^5 ^ ^-2 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.268f, 0.0f], left_rotation: [-0.0114f, 0.0498f, 0.2349f, 0.9707f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^5 ^ ^2 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.288f, 0.0f], left_rotation: [0.1869f, 0.0766f, -0.1274f, 0.9711f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-4 ^ ^-4 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.156f, 0.0f], left_rotation: [-0.1233f, 0.1022f, -0.156f, 0.9747f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-4 ^ ^4 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.239f, 0.0f], left_rotation: [0.2082f, -0.04f, 0.1046f, 0.9717f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^4 ^ ^-4 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.169f, 0.0f], left_rotation: [-0.1311f, 0.0774f, 0.0113f, 0.9883f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^4 ^ ^4 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.225f, 0.0f], left_rotation: [0.1289f, 0.1112f, -0.1368f, 0.9759f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-5 ^ ^-3 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.218f, 0.0f], left_rotation: [-0.1372f, 0.0483f, -0.1709f, 0.9745f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-5 ^ ^3 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.29f, 0.0f], left_rotation: [0.1042f, 0.127f, -0.1089f, 0.9804f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-3 ^ ^-5 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.28f, 0.0f], left_rotation: [-0.2144f, 0.0769f, -0.1f, 0.9686f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-3 ^ ^5 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.261f, 0.0f], left_rotation: [0.1834f, 0.0995f, 0.0811f, 0.9746f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^3 ^ ^-5 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.22f, 0.0f], left_rotation: [-0.1359f, -0.1112f, 0.0133f, 0.9844f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^3 ^ ^5 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.173f, 0.0f], left_rotation: [0.1042f, -0.0051f, 0.0824f, 0.9911f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^5 ^ ^-3 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.215f, 0.0f], left_rotation: [-0.0498f, -0.1f, 0.114f, 0.9872f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^5 ^ ^3 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^-6 ^ ^ align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.188f, 0.0f], left_rotation: [0.2284f, -0.073f, -0.0795f, 0.9676f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^ ^ ^-6 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.186f, 0.0f], left_rotation: [-0.1677f, 0.1023f, 0.0618f, 0.9786f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^ ^ ^6 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.235f, 0.0f], left_rotation: [0.0891f, -0.0445f, 0.1999f, 0.9747f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^6 ^ ^ align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
scoreboard players set #i.chip weapons.calc 3
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.189f, 0.0f], left_rotation: [-0.0607f, -0.03f, -0.1391f, 0.988f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-6 ^ ^-1 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.217f, 0.0f], left_rotation: [-0.078f, 0.1162f, -0.1369f, 0.9806f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-6 ^ ^1 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.272f, 0.0f], left_rotation: [0.1846f, -0.0227f, 0.0443f, 0.9816f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-1 ^ ^-6 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.213f, 0.0f], left_rotation: [-0.209f, 0.027f, 0.0395f, 0.9767f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-1 ^ ^6 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.205f, 0.0f], left_rotation: [0.1806f, -0.0742f, 0.0f, 0.9808f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^1 ^ ^-6 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^1 ^ ^6 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^6 ^ ^-1 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.298f, 0.0f], left_rotation: [-0.0604f, -0.0834f, 0.1493f, 0.9834f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^6 ^ ^1 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.178f, 0.0f], left_rotation: [-0.0231f, -0.0574f, -0.1772f, 0.9822f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-6 ^ ^-2 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.317f, 0.0f], left_rotation: [-0.1186f, 0.0358f, -0.2232f, 0.9669f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-6 ^ ^2 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.225f, 0.0f], left_rotation: [0.1924f, 0.0105f, -0.1467f, 0.9702f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-2 ^ ^-6 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.194f, 0.0f], left_rotation: [-0.2453f, 0.1079f, -0.0767f, 0.9604f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-2 ^ ^6 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^2 ^ ^-6 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.275f, 0.0f], left_rotation: [-0.1151f, -0.0205f, 0.0728f, 0.9905f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^2 ^ ^6 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.252f, 0.0f], left_rotation: [0.0473f, -0.0989f, 0.1321f, 0.9852f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^6 ^ ^-2 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.186f, 0.0f], left_rotation: [0.001f, -0.0208f, 0.2183f, 0.9757f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^6 ^ ^2 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.265f, 0.0f], left_rotation: [0.1755f, 0.0026f, -0.1315f, 0.9757f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-5 ^ ^-4 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.2f, 0.0f], left_rotation: [-0.0665f, 0.0329f, -0.1856f, 0.9798f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-5 ^ ^4 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.304f, 0.0f], left_rotation: [0.1356f, -0.0715f, -0.1919f, 0.9694f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-4 ^ ^-5 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.197f, 0.0f], left_rotation: [-0.2303f, -0.005f, -0.1006f, 0.9679f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-4 ^ ^5 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.232f, 0.0f], left_rotation: [0.1353f, 0.0389f, 0.1281f, 0.9817f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^4 ^ ^-5 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.179f, 0.0f], left_rotation: [-0.1421f, -0.0583f, 0.0229f, 0.9879f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^4 ^ ^5 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.17f, 0.0f], left_rotation: [0.1616f, -0.009f, 0.1381f, 0.9771f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^5 ^ ^-4 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.282f, 0.0f], left_rotation: [-0.1056f, -0.0259f, 0.1364f, 0.9847f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^5 ^ ^4 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.286f, 0.0f], left_rotation: [0.0001f, 0.0056f, -0.1891f, 0.9819f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-6 ^ ^-3 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.331f, 0.0f], left_rotation: [-0.1202f, 0.1156f, -0.1602f, 0.9729f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-6 ^ ^3 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.289f, 0.0f], left_rotation: [0.1746f, 0.0923f, -0.1302f, 0.9716f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-3 ^ ^-6 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.326f, 0.0f], left_rotation: [-0.1391f, 0.0358f, -0.0726f, 0.987f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-3 ^ ^6 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^3 ^ ^-6 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.229f, 0.0f], left_rotation: [-0.1773f, -0.0816f, 0.0182f, 0.9806f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^3 ^ ^6 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.307f, 0.0f], left_rotation: [0.1218f, 0.0776f, 0.1964f, 0.9698f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^6 ^ ^-3 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.187f, 0.0f], left_rotation: [-0.1096f, -0.0818f, 0.2028f, 0.9696f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^6 ^ ^3 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^-7 ^ ^ align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.234f, 0.0f], left_rotation: [0.2532f, -0.0239f, 0.0721f, 0.9644f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^ ^ ^-7 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.312f, 0.0f], left_rotation: [-0.1919f, 0.1217f, 0.0612f, 0.9719f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^ ^ ^7 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^7 ^ ^ align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-7 ^ ^-1 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.339f, 0.0f], left_rotation: [-0.029f, 0.055f, -0.168f, 0.9838f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-7 ^ ^1 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.25f, 0.0f], left_rotation: [0.0735f, 0.0843f, -0.124f, 0.986f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-5 ^ ^-5 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.231f, 0.0f], left_rotation: [-0.1296f, -0.031f, -0.1904f, 0.9726f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-5 ^ ^5 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.309f, 0.0f], left_rotation: [0.1436f, 0.0512f, 0.0422f, 0.9874f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-1 ^ ^-7 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^-1 ^ ^7 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^1 ^ ^-7 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.3f, 0.0f], left_rotation: [-0.1523f, -0.1107f, -0.047f, 0.981f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^1 ^ ^7 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^5 ^ ^-5 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^5 ^ ^5 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^7 ^ ^-1 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^7 ^ ^1 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.227f, 0.0f], left_rotation: [0.1681f, -0.0046f, -0.1584f, 0.973f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-6 ^ ^-4 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^-6 ^ ^4 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.187f, 0.0f], left_rotation: [0.0988f, -0.1175f, -0.0914f, 0.9839f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-4 ^ ^-6 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^-4 ^ ^6 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.19f, 0.0f], left_rotation: [0.1893f, 0.0444f, 0.0352f, 0.9803f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^4 ^ ^-6 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.184f, 0.0f], left_rotation: [-0.099f, 0.0503f, 0.1056f, 0.9882f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^4 ^ ^6 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.339f, 0.0f], left_rotation: [0.0933f, 0.0641f, 0.1047f, 0.988f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^6 ^ ^-4 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.317f, 0.0f], left_rotation: [-0.0275f, -0.0478f, 0.1579f, 0.9859f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^6 ^ ^4 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.19f, 0.0f], left_rotation: [-0.0245f, -0.031f, -0.1723f, 0.9842f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-7 ^ ^-2 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.261f, 0.0f], left_rotation: [-0.0387f, -0.0332f, -0.1491f, 0.9875f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-7 ^ ^2 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.209f, 0.0f], left_rotation: [0.2005f, 0.0065f, -0.1066f, 0.9739f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-2 ^ ^-7 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.256f, 0.0f], left_rotation: [-0.1512f, 0.0826f, -0.0808f, 0.9817f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-2 ^ ^7 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.323f, 0.0f], left_rotation: [0.2053f, 0.03f, 0.0438f, 0.9773f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^2 ^ ^-7 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.291f, 0.0f], left_rotation: [-0.2315f, -0.039f, 0.018f, 0.9719f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^2 ^ ^7 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.291f, 0.0f], left_rotation: [0.0719f, 0.0076f, 0.2595f, 0.963f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^7 ^ ^-2 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^7 ^ ^2 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-7 ^ ^-3 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-7 ^ ^3 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.258f, 0.0f], left_rotation: [0.179f, -0.1096f, -0.1212f, 0.9702f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-3 ^ ^-7 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^-3 ^ ^7 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^3 ^ ^-7 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.318f, 0.0f], left_rotation: [-0.2179f, 0.0848f, 0.0219f, 0.972f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^3 ^ ^7 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.267f, 0.0f], left_rotation: [-0.011f, 0.0242f, 0.2011f, 0.9792f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^7 ^ ^-3 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^7 ^ ^3 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
scoreboard players set #i.chip weapons.calc 2
execute positioned ^-6 ^ ^-5 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-6 ^ ^5 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.24f, 0.0f], left_rotation: [0.1734f, -0.115f, -0.1398f, 0.9681f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-5 ^ ^-6 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^-5 ^ ^6 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.231f, 0.0f], left_rotation: [0.1718f, -0.0815f, 0.0642f, 0.9797f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^5 ^ ^-6 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^5 ^ ^6 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.275f, 0.0f], left_rotation: [0.1109f, -0.019f, 0.1119f, 0.9873f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^6 ^ ^-5 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.239f, 0.0f], left_rotation: [-0.113f, -0.106f, 0.1302f, 0.9793f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^6 ^ ^5 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^-8 ^ ^ align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^ ^ ^-8 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^ ^ ^8 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.237f, 0.0f], left_rotation: [-0.0299f, 0.0396f, 0.1713f, 0.984f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^8 ^ ^ align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^-8 ^ ^-1 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-8 ^ ^1 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.163f, 0.0f], left_rotation: [0.1547f, -0.0301f, -0.1485f, 0.9763f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-7 ^ ^-4 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^-7 ^ ^4 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-4 ^ ^-7 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-4 ^ ^7 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.253f, 0.0f], left_rotation: [0.1787f, -0.0484f, -0.1045f, 0.9771f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-1 ^ ^-8 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.158f, 0.0f], left_rotation: [-0.2157f, 0.059f, -0.0247f, 0.9744f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-1 ^ ^8 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.277f, 0.0f], left_rotation: [0.2664f, 0.0759f, 0.0562f, 0.9592f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^1 ^ ^-8 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^1 ^ ^8 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.262f, 0.0f], left_rotation: [0.2007f, 0.072f, 0.1679f, 0.9625f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^4 ^ ^-7 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^4 ^ ^7 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.237f, 0.0f], left_rotation: [0.0653f, -0.0756f, 0.2521f, 0.9625f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^7 ^ ^-4 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^7 ^ ^4 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.274f, 0.0f], left_rotation: [0.0045f, 0.1186f, 0.1769f, 0.9771f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^8 ^ ^-1 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.255f, 0.0f], left_rotation: [-0.03f, -0.0631f, 0.2513f, 0.9654f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^8 ^ ^1 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^-8 ^ ^-2 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.287f, 0.0f], left_rotation: [-0.1295f, -0.0461f, -0.1577f, 0.9779f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-8 ^ ^2 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^-2 ^ ^-8 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.28f, 0.0f], left_rotation: [-0.2256f, -0.0157f, -0.1096f, 0.9679f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-2 ^ ^8 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.247f, 0.0f], left_rotation: [0.1721f, -0.037f, -0.0333f, 0.9838f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^2 ^ ^-8 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^2 ^ ^8 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.15f, 0.0f], left_rotation: [0.014f, 0.0583f, 0.1708f, 0.9835f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^8 ^ ^-2 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.26f, 0.0f], left_rotation: [-0.0891f, -0.121f, 0.1415f, 0.9785f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^8 ^ ^2 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^-6 ^ ^-6 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-6 ^ ^6 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.223f, 0.0f], left_rotation: [0.137f, -0.0895f, 0.1573f, 0.9739f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^6 ^ ^-6 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^6 ^ ^6 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.221f, 0.0f], left_rotation: [0.1423f, 0.023f, -0.2009f, 0.969f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-8 ^ ^-3 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.149f, 0.0f], left_rotation: [-0.0659f, -0.0245f, -0.2124f, 0.9746f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-8 ^ ^3 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.165f, 0.0f], left_rotation: [0.2032f, 0.0641f, -0.0804f, 0.9737f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-3 ^ ^-8 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.167f, 0.0f], left_rotation: [-0.2042f, -0.0504f, -0.0548f, 0.9761f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-3 ^ ^8 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.146f, 0.0f], left_rotation: [0.2509f, -0.0562f, 0.037f, 0.9657f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^3 ^ ^-8 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.229f, 0.0f], left_rotation: [-0.1851f, -0.0468f, 0.0796f, 0.9784f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^3 ^ ^8 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.176f, 0.0f], left_rotation: [0.167f, -0.0185f, 0.183f, 0.9686f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^8 ^ ^-3 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^8 ^ ^3 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.258f, 0.0f], left_rotation: [0.1483f, 0.0415f, -0.2044f, 0.9667f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-7 ^ ^-5 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^-7 ^ ^5 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-5 ^ ^-7 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-5 ^ ^7 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^5 ^ ^-7 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.167f, 0.0f], left_rotation: [-0.2252f, -0.0389f, 0.1766f, 0.9574f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^5 ^ ^7 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.273f, 0.0f], left_rotation: [0.1409f, 0.0014f, 0.0977f, 0.9852f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^7 ^ ^-5 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^7 ^ ^5 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.235f, 0.0f], left_rotation: [0.1826f, 0.0853f, -0.2185f, 0.9548f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-8 ^ ^-4 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^-8 ^ ^4 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.17f, 0.0f], left_rotation: [0.1638f, 0.0868f, -0.0204f, 0.9825f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-4 ^ ^-8 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^-4 ^ ^8 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.195f, 0.0f], left_rotation: [0.2839f, 0.057f, 0.0718f, 0.9545f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^4 ^ ^-8 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^4 ^ ^8 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.163f, 0.0f], left_rotation: [0.0241f, 0.0706f, 0.1851f, 0.9799f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^8 ^ ^-4 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^8 ^ ^4 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-9 ^ ^ align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^ ^ ^-9 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^ ^ ^9 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.189f, 0.0f], left_rotation: [-0.0288f, 0.0732f, 0.1996f, 0.9767f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^9 ^ ^ align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^-9 ^ ^-1 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-9 ^ ^1 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.211f, 0.0f], left_rotation: [0.1589f, -0.0238f, -0.0966f, 0.9823f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-1 ^ ^-9 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.131f, 0.0f], left_rotation: [-0.2114f, 0.027f, 0.041f, 0.9762f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-1 ^ ^9 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.165f, 0.0f], left_rotation: [0.2739f, -0.1137f, 0.0843f, 0.9513f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^1 ^ ^-9 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.08f, 0.0f], left_rotation: [-0.1754f, -0.0673f, 0.0593f, 0.9804f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^1 ^ ^9 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.069f, 0.0f], left_rotation: [-0.0509f, 0.0f, 0.238f, 0.9699f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^9 ^ ^-1 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.166f, 0.0f], left_rotation: [-0.0361f, -0.065f, 0.2755f, 0.9584f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^9 ^ ^1 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^-9 ^ ^-2 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.091f, 0.0f], left_rotation: [-0.1042f, 0.0709f, -0.1637f, 0.9784f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-9 ^ ^2 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^-7 ^ ^-6 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-7 ^ ^6 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-6 ^ ^-7 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-6 ^ ^7 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.155f, 0.0f], left_rotation: [0.2639f, -0.0537f, -0.0063f, 0.963f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-2 ^ ^-9 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^-2 ^ ^9 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^2 ^ ^-9 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.172f, 0.0f], left_rotation: [-0.2358f, -0.0867f, 0.0819f, 0.9645f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^2 ^ ^9 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.062f, 0.0f], left_rotation: [0.2406f, -0.0938f, 0.0634f, 0.964f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^6 ^ ^-7 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.107f, 0.0f], left_rotation: [-0.0793f, -0.0296f, 0.1621f, 0.9831f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^6 ^ ^7 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.18f, 0.0f], left_rotation: [0.1705f, 0.0695f, 0.1706f, 0.968f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^7 ^ ^-6 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.078f, 0.0f], left_rotation: [-0.1563f, 0.1083f, 0.2487f, 0.9498f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^7 ^ ^6 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.196f, 0.0f], left_rotation: [0.0926f, -0.0825f, 0.164f, 0.9786f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^9 ^ ^-2 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^9 ^ ^2 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
scoreboard players set #i.chip weapons.calc 1
execute positioned ^-8 ^ ^-5 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-8 ^ ^5 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.182f, 0.0f], left_rotation: [0.206f, 0.0001f, -0.0936f, 0.9741f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-5 ^ ^-8 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^-5 ^ ^8 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^5 ^ ^-8 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^5 ^ ^8 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.168f, 0.0f], left_rotation: [0.1049f, 0.0741f, 0.1491f, 0.9804f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^8 ^ ^-5 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.127f, 0.0f], left_rotation: [-0.1789f, -0.1288f, 0.1885f, 0.957f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^8 ^ ^5 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.132f, 0.0f], left_rotation: [0.0061f, -0.0842f, -0.2728f, 0.9584f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-9 ^ ^-3 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^-9 ^ ^3 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.122f, 0.0f], left_rotation: [0.3038f, 0.0689f, 0.0134f, 0.9501f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-3 ^ ^-9 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^-3 ^ ^9 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^3 ^ ^-9 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.02f, 0.0f], left_rotation: [-0.195f, -0.031f, 0.0566f, 0.9787f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^3 ^ ^9 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^9 ^ ^-3 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^9 ^ ^3 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-9 ^ ^-4 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.026f, 0.0f], left_rotation: [-0.0671f, -0.053f, -0.294f, 0.952f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-9 ^ ^4 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, -0.001f, 0.0f], left_rotation: [0.1862f, -0.0431f, -0.1657f, 0.9675f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-4 ^ ^-9 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.002f, 0.0f], left_rotation: [-0.1903f, 0.0232f, -0.1226f, 0.9738f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-4 ^ ^9 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^4 ^ ^-9 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^4 ^ ^9 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.0f, 0.0f], left_rotation: [0.1362f, 0.0359f, 0.1584f, 0.9773f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^9 ^ ^-4 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^9 ^ ^4 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-7 ^ ^-7 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.042f, 0.0f], left_rotation: [-0.2205f, -0.0227f, -0.2124f, 0.9517f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-7 ^ ^7 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.081f, 0.0f], left_rotation: [0.1778f, -0.0545f, 0.1575f, 0.9698f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^7 ^ ^-7 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^7 ^ ^7 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-10 ^ ^ align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-8 ^ ^-6 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-8 ^ ^6 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.002f, 0.0f], left_rotation: [0.1695f, -0.0179f, -0.1189f, 0.9782f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-6 ^ ^-8 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^-6 ^ ^8 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^ ^ ^-10 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^ ^ ^10 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.033f, 0.0f], left_rotation: [0.2285f, 0.0681f, 0.0897f, 0.967f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^6 ^ ^-8 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^6 ^ ^8 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^8 ^ ^-6 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.094f, 0.0f], left_rotation: [-0.1767f, 0.0111f, 0.2399f, 0.9545f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^8 ^ ^6 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, -0.052f, 0.0f], left_rotation: [0.0468f, 0.095f, 0.2961f, 0.9493f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^10 ^ ^ align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^-10 ^ ^-1 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-10 ^ ^1 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-1 ^ ^-10 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-1 ^ ^10 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, -0.023f, 0.0f], left_rotation: [0.2516f, -0.1002f, -0.0573f, 0.9609f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^1 ^ ^-10 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.015f, 0.0f], left_rotation: [-0.2577f, 0.0601f, -0.0093f, 0.9643f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^1 ^ ^10 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.048f, 0.0f], left_rotation: [0.0802f, -0.097f, 0.201f, 0.9715f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^10 ^ ^-1 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^10 ^ ^1 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-10 ^ ^-2 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-10 ^ ^2 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-2 ^ ^-10 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-2 ^ ^10 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^2 ^ ^-10 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, 0.066f, 0.0f], left_rotation: [-0.194f, 0.0329f, -0.0003f, 0.9804f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^2 ^ ^10 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, -0.001f, 0.0f], left_rotation: [-0.0089f, 0.0166f, 0.2784f, 0.9603f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^10 ^ ^-2 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, -0.074f, 0.0f], left_rotation: [-0.0224f, 0.0416f, 0.244f, 0.9686f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^10 ^ ^2 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, -0.004f, 0.0f], left_rotation: [0.1915f, 0.0203f, -0.2188f, 0.9566f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-9 ^ ^-5 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^-9 ^ ^5 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-5 ^ ^-9 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-5 ^ ^9 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^5 ^ ^-9 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^5 ^ ^9 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^9 ^ ^-5 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^9 ^ ^5 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-10 ^ ^-3 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-10 ^ ^3 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-3 ^ ^-10 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-3 ^ ^10 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^3 ^ ^-10 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^3 ^ ^10 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, -0.124f, 0.0f], left_rotation: [0.0967f, -0.0585f, 0.244f, 0.9632f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^10 ^ ^-3 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^10 ^ ^3 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-8 ^ ^-7 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-8 ^ ^7 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-7 ^ ^-8 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-7 ^ ^8 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, -0.151f, 0.0f], left_rotation: [0.2182f, -0.007f, 0.1447f, 0.9651f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^7 ^ ^-8 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^7 ^ ^8 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^8 ^ ^-7 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^8 ^ ^7 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-10 ^ ^-4 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-10 ^ ^4 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, -0.134f, 0.0f], left_rotation: [0.1991f, 0.0831f, 0.0035f, 0.9764f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-4 ^ ^-10 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, -0.06f, 0.0f], left_rotation: [-0.2345f, 0.1249f, -0.0302f, 0.9636f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-4 ^ ^10 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^4 ^ ^-10 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^4 ^ ^10 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^10 ^ ^-4 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^10 ^ ^4 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, -0.189f, 0.0f], left_rotation: [0.0754f, -0.0831f, -0.2667f, 0.9572f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-9 ^ ^-6 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^-9 ^ ^6 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-6 ^ ^-9 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-6 ^ ^9 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, -0.094f, 0.0f], left_rotation: [0.2664f, -0.0253f, 0.0678f, 0.9611f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^6 ^ ^-9 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^6 ^ ^9 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^9 ^ ^-6 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, -0.17f, 0.0f], left_rotation: [-0.1375f, 0.0483f, 0.2083f, 0.9671f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^9 ^ ^6 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, -0.118f, 0.0f], left_rotation: [0.0544f, -0.0635f, -0.2803f, 0.9563f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-11 ^ ^ align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^ ^ ^-11 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^ ^ ^11 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^11 ^ ^ align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-11 ^ ^-1 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-11 ^ ^1 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-1 ^ ^-11 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, -0.226f, 0.0f], left_rotation: [-0.2986f, 0.0015f, -0.0371f, 0.9537f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-1 ^ ^11 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^1 ^ ^-11 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^1 ^ ^11 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, -0.241f, 0.0f], left_rotation: [-0.0323f, -0.1261f, 0.2441f, 0.961f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^11 ^ ^-1 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^11 ^ ^1 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-11 ^ ^-2 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-11 ^ ^2 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, -0.27f, 0.0f], left_rotation: [0.1848f, -0.0878f, -0.2244f, 0.9528f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-10 ^ ^-5 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^-10 ^ ^5 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-5 ^ ^-10 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, -0.133f, 0.0f], left_rotation: [-0.239f, 0.0969f, -0.0609f, 0.9642f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-5 ^ ^10 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^-2 ^ ^-11 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-2 ^ ^11 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^2 ^ ^-11 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, -0.257f, 0.0f], left_rotation: [-0.2714f, 0.0391f, 0.0918f, 0.9573f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^2 ^ ^11 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^5 ^ ^-10 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^5 ^ ^10 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^10 ^ ^-5 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^10 ^ ^5 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^11 ^ ^-2 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^11 ^ ^2 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-8 ^ ^-8 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-8 ^ ^8 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^8 ^ ^-8 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, -0.289f, 0.0f], left_rotation: [-0.217f, -0.0323f, 0.1019f, 0.9703f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^8 ^ ^8 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^-11 ^ ^-3 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-11 ^ ^3 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-9 ^ ^-7 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-9 ^ ^7 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, -0.3f, 0.0f], left_rotation: [0.1933f, -0.0638f, -0.181f, 0.9622f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-7 ^ ^-9 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^-7 ^ ^9 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-3 ^ ^-11 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, -0.235f, 0.0f], left_rotation: [-0.2353f, 0.0145f, -0.0879f, 0.9678f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-3 ^ ^11 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^3 ^ ^-11 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^3 ^ ^11 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, -0.198f, 0.0f], left_rotation: [0.2111f, -0.0844f, 0.042f, 0.9729f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^7 ^ ^-9 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^7 ^ ^9 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^9 ^ ^-7 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^9 ^ ^7 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^11 ^ ^-3 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^11 ^ ^3 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-10 ^ ^-6 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-10 ^ ^6 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-6 ^ ^-10 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-6 ^ ^10 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, -0.287f, 0.0f], left_rotation: [0.2122f, -0.0762f, 0.1538f, 0.962f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^6 ^ ^-10 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^6 ^ ^10 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^10 ^ ^-6 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, -0.211f, 0.0f], left_rotation: [-0.0531f, -0.0875f, 0.2525f, 0.9622f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^10 ^ ^6 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^-11 ^ ^-4 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-11 ^ ^4 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-4 ^ ^-11 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-4 ^ ^11 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^4 ^ ^-11 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^4 ^ ^11 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^11 ^ ^-4 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^11 ^ ^4 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-12 ^ ^ align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^ ^ ^-12 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, -0.404f, 0.0f], left_rotation: [-0.2466f, 0.0168f, -0.0535f, 0.9675f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^ ^ ^12 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^12 ^ ^ align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-12 ^ ^-1 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-12 ^ ^1 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-9 ^ ^-8 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-9 ^ ^8 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-8 ^ ^-9 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-8 ^ ^9 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, -0.365f, 0.0f], left_rotation: [0.2855f, -0.0763f, -0.1298f, 0.9465f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-1 ^ ^-12 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^-1 ^ ^12 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^1 ^ ^-12 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, -0.412f, 0.0f], left_rotation: [-0.2287f, -0.1287f, -0.0398f, 0.9641f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^1 ^ ^12 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^8 ^ ^-9 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^8 ^ ^9 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^9 ^ ^-8 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^9 ^ ^8 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^12 ^ ^-1 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^12 ^ ^1 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-11 ^ ^-5 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-11 ^ ^5 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-5 ^ ^-11 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-5 ^ ^11 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^5 ^ ^-11 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^5 ^ ^11 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, -0.414f, 0.0f], left_rotation: [0.1638f, -0.062f, 0.2686f, 0.9472f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^11 ^ ^-5 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^11 ^ ^5 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, -0.336f, 0.0f], left_rotation: [0.0612f, -0.0707f, -0.2991f, 0.9496f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-12 ^ ^-2 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^-12 ^ ^2 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-2 ^ ^-12 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-2 ^ ^12 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^2 ^ ^-12 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^2 ^ ^12 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^12 ^ ^-2 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^12 ^ ^2 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-10 ^ ^-7 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^-10 ^ ^7 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, -0.42f, 0.0f], left_rotation: [0.1319f, 0.0171f, -0.1792f, 0.9748f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-7 ^ ^-10 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
data modify storage weapons:tmp heave set value {to: {transformation: {translation: [0.0f, -0.3f, 0.0f], left_rotation: [-0.249f, -0.0884f, -0.2222f, 0.9385f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, interpolation_duration: 3, start_interpolation: 0}}
execute positioned ^-7 ^ ^10 align xyz positioned ~0.5 ~ ~0.5 run function weapons:impact/column
execute positioned ^7 ^ ^-10 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^7 ^ ^10 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^10 ^ ^-7 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
execute positioned ^10 ^ ^7 align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #weapons:ground run function weapons:impact/chips
