# As a temporary marker one block ahead of the enemy: its position (×1000) into #dx #dz.
execute store result score #dx weapons.calc run data get entity @s Pos[0] 1000
execute store result score #dz weapons.calc run data get entity @s Pos[2] 1000
kill @s
