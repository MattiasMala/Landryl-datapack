execute unless score #cast.number weapons.calc matches 64 run return 0
execute unless score @s weapons.attack matches 2 run return 0
scoreboard players operation #mark.by weapons.calc = @s weapons.pid
execute as @e[type=#weapons:wild, distance=..12, tag=!weapons.thing] unless data entity @s Owner at @s run function weapons:node/telum/wild_call/join
