scoreboard players set #i.hold weapons.calc 80
execute store result score #i.pick weapons.calc run random value 0..2
execute summon minecraft:marker run function weapons:impact/trench/10
execute if block ~ ~-1 ~ #weapons:ground run function weapons:impact/rubble/2
