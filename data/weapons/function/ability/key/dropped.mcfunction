scoreboard players set @s weapons.dropped 0
data remove storage weapons:tmp key
data modify storage weapons:tmp key.me set from entity @s UUID
execute store result storage weapons:tmp key.selected int 1 run data get entity @s SelectedItemSlot
tag @s add weapons.dropper
execute as @e[type=minecraft:item, distance=..8] if items entity @s contents *[minecraft:custom_data~{weapon: {}}] if function weapons:ability/key/thrown run function weapons:ability/key/return
tag @s remove weapons.dropper
