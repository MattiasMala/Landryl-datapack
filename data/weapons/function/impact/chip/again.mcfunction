scoreboard players set @s weapons.heave 0
execute store result score @s weapons.heave.end run random value 0..14
scoreboard players operation @s weapons.heave.end += #i.hold weapons.calc
execute if score @s weapons.chip >= #i.stage weapons.calc run return 0
scoreboard players operation @s weapons.chip = #i.stage weapons.calc
execute if score @s weapons.chip matches 8.. run scoreboard players set @s weapons.chip 7
execute if score @s weapons.chip matches 0 run item modify entity @s contents weapons:vfx/frame_0
execute if score @s weapons.chip matches 1 run item modify entity @s contents weapons:vfx/frame_1
execute if score @s weapons.chip matches 2 run item modify entity @s contents weapons:vfx/frame_2
execute if score @s weapons.chip matches 3 run item modify entity @s contents weapons:vfx/frame_3
execute if score @s weapons.chip matches 4 run item modify entity @s contents weapons:vfx/frame_4
execute if score @s weapons.chip matches 5 run item modify entity @s contents weapons:vfx/frame_5
execute if score @s weapons.chip matches 6 run item modify entity @s contents weapons:vfx/frame_6
execute if score @s weapons.chip matches 7 run item modify entity @s contents weapons:vfx/frame_7
