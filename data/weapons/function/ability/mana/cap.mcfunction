scoreboard players operation #t weapons.calc = @s weapons.mana_max
scoreboard players operation #t weapons.calc *= #thousand weapons.calc
execute if score @s weapons.mana > #t weapons.calc run scoreboard players operation @s weapons.mana = #t weapons.calc
