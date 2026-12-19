scoreboard players remove @s weapons.p.life 1
execute if score @s weapons.p.life matches ..0 run return run function weapons:combat/projectile/expire
scoreboard players operation #owner weapons.calc = @s weapons.p.owner
execute if score @s weapons.p.home matches 1.. run function weapons:combat/projectile/seek
execute if score @s weapons.p.curve matches 1.. unless score @s weapons.p.home matches 1.. run function weapons:combat/projectile/curve
execute if score @s weapons.p.deflect matches 1.. at @s run function weapons:node/gladius/deflecting_wind/gust
execute if score @s weapons.p.speed matches 1.. at @s if function weapons:combat/projectile/step run return 0
execute if score @s weapons.p.speed matches 2.. at @s if function weapons:combat/projectile/step run return 0
execute if score @s weapons.p.speed matches 3.. at @s if function weapons:combat/projectile/step run return 0
execute if score @s weapons.p.speed matches 4.. at @s if function weapons:combat/projectile/step run return 0
execute if score @s weapons.p.speed matches 5.. at @s if function weapons:combat/projectile/step run return 0
execute if score @s weapons.p.speed matches 6.. at @s if function weapons:combat/projectile/step run return 0
execute if score @s weapons.p.speed matches 7.. at @s if function weapons:combat/projectile/step run return 0
execute if score @s weapons.p.speed matches 8.. at @s if function weapons:combat/projectile/step run return 0
execute if score @s weapons.p.gravity matches 1 at @s run tp @s ~ ~ ~ ~ ~1
execute if score @s weapons.p.gravity matches 3 at @s run tp @s ~ ~ ~ ~ ~3
execute if score @s weapons.p.gravity matches 7 at @s run tp @s ~ ~ ~ ~ ~7
