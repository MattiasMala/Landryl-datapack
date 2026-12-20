execute unless score @s weapons.attack matches 4 run return 0
execute if score #p.crit weapons.calc matches 1 run function weapons:node/gladius/unstoppable_force/calm
scoreboard players set #t weapons.calc 1200
scoreboard players operation #p.damage weapons.calc *= #t weapons.calc
scoreboard players operation #p.damage weapons.calc /= #thousand weapons.calc
scoreboard players operation #p.earth weapons.calc *= #t weapons.calc
scoreboard players operation #p.earth weapons.calc /= #thousand weapons.calc
scoreboard players operation #p.thunder weapons.calc *= #t weapons.calc
scoreboard players operation #p.thunder weapons.calc /= #thousand weapons.calc
scoreboard players operation #p.water weapons.calc *= #t weapons.calc
scoreboard players operation #p.water weapons.calc /= #thousand weapons.calc
scoreboard players operation #p.fire weapons.calc *= #t weapons.calc
scoreboard players operation #p.fire weapons.calc /= #thousand weapons.calc
scoreboard players operation #p.air weapons.calc *= #t weapons.calc
scoreboard players operation #p.air weapons.calc /= #thousand weapons.calc
scoreboard players operation #p.knockback weapons.calc += #p.knockback weapons.calc
