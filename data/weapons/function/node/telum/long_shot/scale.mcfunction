scoreboard players operation #long.d weapons.calc = #p.steps weapons.calc
scoreboard players set #t weapons.calc 10
scoreboard players operation #long.d weapons.calc /= #t weapons.calc
execute if score #long.d weapons.calc matches ..0 run return 0
execute if score #long.d weapons.calc matches 11.. run scoreboard players set #long.d weapons.calc 10
scoreboard players set #t weapons.calc 50
scoreboard players operation #long.d weapons.calc *= #t weapons.calc
scoreboard players add #long.d weapons.calc 1000
scoreboard players operation #hit_damage weapons.calc *= #long.d weapons.calc
scoreboard players operation #hit_damage weapons.calc /= #thousand weapons.calc
particle minecraft:dust{color: [0.949d, 0.831d, 0.416d], scale: 1.0d} ~ ~1.0 ~ 0.3 0.2 0.3 0 3 force
