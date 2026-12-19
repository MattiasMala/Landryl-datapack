execute unless score @s weapons.attack matches 4 run return 0
execute if entity @s[predicate=weapons:on_ground] run return run function weapons:node/gladius/eye_of_the_storm/grounded
scoreboard players set #t weapons.calc 1300
scoreboard players operation #p.damage weapons.calc *= #t weapons.calc
scoreboard players operation #p.damage weapons.calc /= #thousand weapons.calc
particle minecraft:dust{color: [0.337d, 0.839d, 0.761d], scale: 1.0d} ~ ~1.0 ~ 0.3 0.2 0.3 0 2 force
