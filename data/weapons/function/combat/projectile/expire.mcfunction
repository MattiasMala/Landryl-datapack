scoreboard players set #landed weapons.calc 3
execute if score @s weapons.p.event matches 1.. at @s run function weapons:combat/projectile/stopped
kill @s
