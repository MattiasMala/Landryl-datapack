execute unless score @s weapons.a.rushing matches 1 run return 0
scoreboard players operation #me weapons.calc = @s weapons.pid
execute rotated ~ 0 positioned ^ ^ ^1.2 as @e[distance=..1.6, type=!#weapons:not_target, type=!player, tag=!weapons.thing, tag=!weapons.companion] unless score @s weapons.a.rushed = #me weapons.calc run tag @s add weapons.target
execute if entity @e[tag=weapons.target] run function weapons:ability/gravis/bull_rush/ram
scoreboard players operation #me weapons.calc = @s weapons.pid
execute rotated ~ 0 positioned ^ ^ ^1.8 if block ~ ~ ~ #weapons:passable as @e[distance=..12, type=!#weapons:not_target, type=!player, tag=!weapons.dummy] if score @s weapons.a.rushed = #me weapons.calc run tp @s ~ ~ ~
function weapons:node/gravis/battering_ram/tick
