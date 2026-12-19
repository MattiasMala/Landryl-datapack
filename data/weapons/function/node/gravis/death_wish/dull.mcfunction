execute unless score @s weapons.attack matches 5 run return 0
scoreboard players operation #twice weapons.calc = @s weapons.hp
scoreboard players operation #twice weapons.calc += @s weapons.hp
execute if score #twice weapons.calc < @s weapons.max_hp run return 0
scoreboard players set #t weapons.calc 500
scoreboard players operation #heal weapons.calc *= #t weapons.calc
scoreboard players operation #heal weapons.calc /= #thousand weapons.calc
