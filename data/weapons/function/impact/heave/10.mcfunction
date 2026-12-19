scoreboard players set #i.hold weapons.calc 120
execute store result score #i.pick weapons.calc run random value 0..2
execute if score #i.pick weapons.calc matches 0 run function weapons:impact/trench/12/0
execute if score #i.pick weapons.calc matches 1 run function weapons:impact/trench/12/1
execute if score #i.pick weapons.calc matches 2 run function weapons:impact/trench/12/2
execute if block ~ ~-1 ~ #weapons:ground run function weapons:impact/rubble/3
