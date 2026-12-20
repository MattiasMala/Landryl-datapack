loot replace entity @s contents mine ~ ~-1 ~ minecraft:netherite_pickaxe[minecraft:enchantments={"minecraft:silk_touch": 1}]
tp @s ~ ~ ~ ~ 0
data merge entity @s {transformation: {translation: [0.0f, -0.62f, 0.0f], left_rotation: [0.0f, 0.0f, 0.0f, 1.0f], scale: [0.98f, 0.98f, 0.98f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}}
tag @s add weapons.heave
tag @s add weapons.raised
tag @s add weapons.flipped
data modify entity @s transformation.right_rotation set value [1.0f, 0.0f, 0.0f, 0.0f]
function weapons:impact/raise/again
