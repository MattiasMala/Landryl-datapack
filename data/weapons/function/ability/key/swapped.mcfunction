data remove storage weapons:tmp key
data modify storage weapons:tmp key.slot set from entity @s equipment.offhand.components."minecraft:custom_data".weapon.slot
execute store result storage weapons:tmp key.selected int 1 run data get entity @s SelectedItemSlot
summon minecraft:item_display ~ ~ ~ {Tags: ["weapons.swap"]}
item replace entity @e[type=minecraft:item_display, tag=weapons.swap, limit=1, sort=nearest] contents from entity @s weapon.offhand
function weapons:ability/key/swap_back with storage weapons:tmp key
kill @e[type=minecraft:item_display, tag=weapons.swap]
