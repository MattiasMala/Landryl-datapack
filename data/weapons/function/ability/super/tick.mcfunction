function weapons:ability/super/filling
execute unless score #filling weapons.calc matches 1 run return 0
scoreboard players add @s weapons.super 21
