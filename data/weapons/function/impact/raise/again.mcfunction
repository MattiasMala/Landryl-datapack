data modify entity @s item.components."minecraft:custom_data" set from storage weapons:tmp heave
tag @s remove weapons.sinking
scoreboard players set @s weapons.heave 0
execute store result score @s weapons.heave.end run random value 0..14
scoreboard players operation @s weapons.heave.end += #i.hold weapons.calc
