execute unless score @s weapons.attack matches 1 run return 0
scoreboard players set #t weapons.calc 300
scoreboard players operation #pyre weapons.calc = #hit.fire weapons.calc
scoreboard players operation #pyre weapons.calc *= #t weapons.calc
scoreboard players operation #pyre weapons.calc /= #thousand weapons.calc
execute unless score #pyre weapons.calc matches 1.. run return 0
scoreboard players operation #p.damage weapons.calc += #pyre weapons.calc
scoreboard players add #t weapons.calc 1000
scoreboard players operation #p.fire weapons.calc *= #t weapons.calc
scoreboard players operation #p.fire weapons.calc /= #thousand weapons.calc
