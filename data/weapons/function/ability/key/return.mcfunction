data modify storage weapons:tmp key.slot set from entity @s Item.components."minecraft:custom_data".weapon.slot
tag @s add weapons.returning
execute as @a[tag=weapons.dropper, limit=1] run function weapons:ability/key/put with storage weapons:tmp key
tag @s remove weapons.returning
