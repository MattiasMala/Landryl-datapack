execute store result score #i.pick weapons.calc run random value 0..11
execute if score #i.pick weapons.calc matches 0 rotated 0 0 run function weapons:impact/rubble/1/0
execute if score #i.pick weapons.calc matches 1 rotated 90 0 run function weapons:impact/rubble/1/0
execute if score #i.pick weapons.calc matches 2 rotated 180 0 run function weapons:impact/rubble/1/0
execute if score #i.pick weapons.calc matches 3 rotated -90 0 run function weapons:impact/rubble/1/0
execute if score #i.pick weapons.calc matches 4 rotated 0 0 run function weapons:impact/rubble/1/1
execute if score #i.pick weapons.calc matches 5 rotated 90 0 run function weapons:impact/rubble/1/1
execute if score #i.pick weapons.calc matches 6 rotated 180 0 run function weapons:impact/rubble/1/1
execute if score #i.pick weapons.calc matches 7 rotated -90 0 run function weapons:impact/rubble/1/1
execute if score #i.pick weapons.calc matches 8 rotated 0 0 run function weapons:impact/rubble/1/2
execute if score #i.pick weapons.calc matches 9 rotated 90 0 run function weapons:impact/rubble/1/2
execute if score #i.pick weapons.calc matches 10 rotated 180 0 run function weapons:impact/rubble/1/2
execute if score #i.pick weapons.calc matches 11 rotated -90 0 run function weapons:impact/rubble/1/2
execute as @e[type=minecraft:item_display, tag=weapons.rubble, distance=..0.1, limit=1] run function weapons:impact/crumbs with entity @s item
