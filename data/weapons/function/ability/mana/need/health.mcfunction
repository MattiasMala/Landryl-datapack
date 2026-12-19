function weapons:ability/mana/toll
execute unless score @s weapons.hp > #mana.toll weapons.calc run scoreboard players set #mana_need weapons.calc 2
