function weapons:combat/projectile/load
execute if score #p.burst weapons.calc matches 2 if score #p.reach weapons.calc matches 100 at @e[tag=weapons.target, sort=nearest, limit=1] run tag @e[distance=..2, type=!#weapons:not_target, type=!player, tag=!weapons.companion] add weapons.burst
execute if score #p.burst weapons.calc matches 2 if score #p.reach weapons.calc matches 100 unless entity @e[tag=weapons.target] run tag @e[distance=..2, type=!#weapons:not_target, type=!player, tag=!weapons.companion] add weapons.burst
execute if score #p.burst weapons.calc matches 3 if score #p.reach weapons.calc matches 100 at @e[tag=weapons.target, sort=nearest, limit=1] run tag @e[distance=..3, type=!#weapons:not_target, type=!player, tag=!weapons.companion] add weapons.burst
execute if score #p.burst weapons.calc matches 3 if score #p.reach weapons.calc matches 100 unless entity @e[tag=weapons.target] run tag @e[distance=..3, type=!#weapons:not_target, type=!player, tag=!weapons.companion] add weapons.burst
execute if score #p.burst weapons.calc matches 4 if score #p.reach weapons.calc matches 100 at @e[tag=weapons.target, sort=nearest, limit=1] run tag @e[distance=..4, type=!#weapons:not_target, type=!player, tag=!weapons.companion] add weapons.burst
execute if score #p.burst weapons.calc matches 4 if score #p.reach weapons.calc matches 100 unless entity @e[tag=weapons.target] run tag @e[distance=..4, type=!#weapons:not_target, type=!player, tag=!weapons.companion] add weapons.burst
execute if score #p.burst weapons.calc matches 1.. unless score #p.reach weapons.calc matches 100 run function weapons:combat/projectile/burst_far
execute if entity @e[tag=weapons.burst] at @e[tag=weapons.target, sort=nearest, limit=1] run function weapons:combat/projectile/impact/nested_execute_0
execute if entity @e[tag=weapons.burst] unless entity @e[tag=weapons.target] run function weapons:combat/projectile/impact/nested_execute_1
tag @e[tag=weapons.burst] add weapons.target
tag @e[tag=weapons.burst] remove weapons.burst
execute if score #p.burst weapons.calc matches 1.. run tag @e[type=minecraft:armor_stand, tag=weapons.target, tag=!weapons.dummy] remove weapons.target
execute unless score #p.burst weapons.calc matches 1.. run tag @e[tag=weapons.target, sort=nearest, limit=1] add weapons.first
execute unless score #p.burst weapons.calc matches 1.. run tag @e[tag=weapons.target, tag=!weapons.first] remove weapons.target
tag @e[tag=weapons.first] remove weapons.first
execute rotated ~ 0 as @e[tag=weapons.target] positioned as @s run function weapons:combat/hit
scoreboard players set #landed weapons.calc 1
execute if score #p.event weapons.calc matches 1.. run function weapons:ability/landed
execute if score #p.arrow weapons.calc matches 1 run function weapons:ability/arrow
tag @e[tag=weapons.target] remove weapons.target
tag @a[tag=weapons.owner] remove weapons.owner
particle minecraft:crit ~ ~ ~ 0.2 0.2 0.2 0.3 8 force
kill @s
return 1
