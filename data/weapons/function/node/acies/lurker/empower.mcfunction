execute unless score @s weapons.attack matches 3 run return 0
execute at @s unless predicate weapons:node/acies/lurker_dark run return 0
scoreboard players set #t weapons.calc 1200
scoreboard players operation #p.damage weapons.calc *= #t weapons.calc
scoreboard players operation #p.damage weapons.calc /= #thousand weapons.calc
execute at @s positioned ~ ~1.2 ~ run particle minecraft:dust{color: [0.627d, 0.439d, 0.941d], scale: 1.0d} ~ ~ ~ 0.35 0.2 0.35 0 2 force
