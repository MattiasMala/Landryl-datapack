execute positioned ^ ^0.5 ^1.25 if block ~ ~ ~ #weapons:passable run tp @s ~ ~-0.5 ~
execute positioned ^ ^0.5 ^1.25 unless block ~ ~ ~ #weapons:passable positioned ~ ~1 ~ if block ~ ~ ~ #weapons:passable run tp @s ~ ~-0.5 ~
execute at @s run particle minecraft:block{block_state: "minecraft:dirt"} ~ ~0.1 ~ 0.4 0.1 0.4 0 6
execute at @s run particle minecraft:cloud ~ ~0.2 ~ 0.3 0.1 0.3 0.02 1
scoreboard players operation #owner weapons.calc = @s weapons.t.owner
execute at @s as @e[distance=..1.8, type=!#weapons:not_target, type=!player, tag=!weapons.thing] unless score @s weapons.a.herd_hit = #owner weapons.calc run tag @s add weapons.target
execute if entity @e[tag=weapons.target] at @s run function weapons:ability/telum/stampede/trample
