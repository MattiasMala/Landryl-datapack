loot replace entity @s contents mine ~ ~-1 ~ minecraft:netherite_pickaxe[minecraft:enchantments={"minecraft:silk_touch": 1}]
execute unless data entity @s item.id run return run kill @s
tp @s ~ ~ ~ ~ 0
data merge entity @s {transformation: {translation: [0.0f, -0.62f, 0.0f], left_rotation: [0.0f, 0.0f, 0.0f, 1.0f], scale: [0.98f, 0.98f, 0.98f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}}
tag @s add weapons.heave
tag @s add weapons.raised
function weapons:impact/raise/shape
function weapons:impact/raise/again
execute if block ~ ~-1 ~ #minecraft:slabs[type=double] summon minecraft:item_display run function weapons:impact/raise/upper
