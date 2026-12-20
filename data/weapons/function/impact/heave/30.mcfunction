scoreboard players set #i.hold weapons.calc 120
execute store result score #i.pick weapons.calc run random value 0..11
execute if score #i.pick weapons.calc matches 0 rotated 0 0 run function weapons:impact/crater/10_0/0
execute if score #i.pick weapons.calc matches 1 rotated 90 0 run function weapons:impact/crater/10_0/0
execute if score #i.pick weapons.calc matches 2 rotated 180 0 run function weapons:impact/crater/10_0/0
execute if score #i.pick weapons.calc matches 3 rotated -90 0 run function weapons:impact/crater/10_0/0
execute if score #i.pick weapons.calc matches 4 rotated 0 0 run function weapons:impact/crater/10_0/1
execute if score #i.pick weapons.calc matches 5 rotated 90 0 run function weapons:impact/crater/10_0/1
execute if score #i.pick weapons.calc matches 6 rotated 180 0 run function weapons:impact/crater/10_0/1
execute if score #i.pick weapons.calc matches 7 rotated -90 0 run function weapons:impact/crater/10_0/1
execute if score #i.pick weapons.calc matches 8 rotated 0 0 run function weapons:impact/crater/10_0/2
execute if score #i.pick weapons.calc matches 9 rotated 90 0 run function weapons:impact/crater/10_0/2
execute if score #i.pick weapons.calc matches 10 rotated 180 0 run function weapons:impact/crater/10_0/2
execute if score #i.pick weapons.calc matches 11 rotated -90 0 run function weapons:impact/crater/10_0/2
execute if block ~ ~-1 ~ #weapons:ground run function weapons:impact/rubble/3
