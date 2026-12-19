function weapons:combat/projectile/load
execute rotated ~ 0 as @e[tag=weapons.target] positioned as @s run function weapons:combat/hit
scoreboard players operation @e[tag=weapons.target] weapons.pierced = @s weapons.p.serial
scoreboard players set #landed weapons.calc 1
execute if score #p.event weapons.calc matches 1.. run function weapons:ability/landed
execute if score #p.arrow weapons.calc matches 1 run function weapons:ability/arrow
tag @e[tag=weapons.target] remove weapons.target
tag @a[tag=weapons.owner] remove weapons.owner
particle minecraft:crit ~ ~ ~ 0.2 0.2 0.2 0.3 6 force
