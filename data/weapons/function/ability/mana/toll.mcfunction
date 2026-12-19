scoreboard players operation #mana.toll weapons.calc = @s weapons.max_hp
scoreboard players operation #mana.toll weapons.calc *= #mana_cost weapons.calc
scoreboard players set #t weapons.calc 200
scoreboard players operation #mana.toll weapons.calc /= #t weapons.calc
