tag @s add weapons.kindled
scoreboard players set #t weapons.calc 1300
scoreboard players operation @s weapons.p.damage *= #t weapons.calc
scoreboard players operation @s weapons.p.damage /= #thousand weapons.calc
scoreboard players operation @s weapons.p.earth *= #t weapons.calc
scoreboard players operation @s weapons.p.earth /= #thousand weapons.calc
scoreboard players operation @s weapons.p.thunder *= #t weapons.calc
scoreboard players operation @s weapons.p.thunder /= #thousand weapons.calc
scoreboard players operation @s weapons.p.water *= #t weapons.calc
scoreboard players operation @s weapons.p.water /= #thousand weapons.calc
scoreboard players operation @s weapons.p.fire *= #t weapons.calc
scoreboard players operation @s weapons.p.fire /= #thousand weapons.calc
scoreboard players operation @s weapons.p.air *= #t weapons.calc
scoreboard players operation @s weapons.p.air /= #thousand weapons.calc
particle minecraft:flame ~ ~ ~ 0.15 0.15 0.15 0.03 8 force
