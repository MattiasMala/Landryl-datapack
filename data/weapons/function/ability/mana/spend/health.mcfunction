function weapons:ability/mana/toll
scoreboard players operation @s weapons.a.toll_spent = #mana.toll weapons.calc
scoreboard players operation @s weapons.hp -= #mana.toll weapons.calc
execute if score @s weapons.hp matches ..0 run scoreboard players set @s weapons.hp 1
