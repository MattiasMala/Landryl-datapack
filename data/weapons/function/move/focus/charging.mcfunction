scoreboard players add @s weapons.charge 1
execute if score @s weapons.charge matches 40.. run return run function weapons:move/focus/release
execute unless score @s weapons.holding matches 1.. run function weapons:move/focus/release
