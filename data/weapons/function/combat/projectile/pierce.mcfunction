tag @a[tag=weapons.target] remove weapons.target
tag @e[type=minecraft:armor_stand, tag=weapons.target, tag=!weapons.dummy] remove weapons.target
scoreboard players operation #serial_now weapons.calc = @s weapons.p.serial
execute as @e[tag=weapons.target] if score @s weapons.pierced = #serial_now weapons.calc run tag @s remove weapons.target
execute if entity @e[tag=weapons.target] run function weapons:combat/projectile/through
execute unless block ~ ~ ~ #weapons:passable run return run function weapons:combat/projectile/hit_block
return 0
