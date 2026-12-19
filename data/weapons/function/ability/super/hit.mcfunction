scoreboard players operation #gain weapons.calc = #p.factor weapons.calc
scoreboard players set #t weapons.calc 1000
scoreboard players operation #gain weapons.calc *= #t weapons.calc
scoreboard players operation #gain weapons.calc /= #thousand weapons.calc
scoreboard players operation @s weapons.super += #gain weapons.calc
execute if score @s weapons.super matches 100001.. run scoreboard players set @s weapons.super 100000
