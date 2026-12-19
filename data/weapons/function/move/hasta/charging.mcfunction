scoreboard players add @s weapons.charge 1
execute if score @s weapons.charge matches 30.. run return run function weapons:move/hasta/release
execute unless score @s weapons.holding matches 1.. run function weapons:move/hasta/release
