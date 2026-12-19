loot replace entity @s contents mine ~ ~-1 ~ minecraft:netherite_pickaxe[minecraft:enchantments={"minecraft:silk_touch": 1}]
execute unless data entity @s item.id run return run kill @s
tp @s ~ ~ ~ ~ 0
data modify entity @s transformation set from storage weapons:tmp piece
data modify entity @s item.components."minecraft:custom_data" set from storage weapons:tmp heave
tag @s add weapons.heave
tag @s add weapons.rubble
scoreboard players set @s weapons.heave 0
