particle minecraft:dust{color: [0.824d, 0.698d, 0.298d], scale: 1.3d} ~ ~ ~ 0.04 0.04 0.04 0 2 force
scoreboard players remove #arc weapons.calc 1
execute if score #arc weapons.calc matches 1.. positioned ^ ^ ^0.5 positioned ~ ~-1 ~ unless entity @e[tag=weapons.arc_end, distance=..0.6] positioned ~ ~1 ~ run function weapons:ability/arc/earth
