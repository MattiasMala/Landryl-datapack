scoreboard players operation @s weapons.a.spell_eater_count += #eater.ate weapons.calc
execute if score @s weapons.a.spell_eater_count matches 5.. run scoreboard players set @s weapons.a.spell_eater_count 4
execute if score @s weapons.a.spell_eater_count matches 1 run function weapons:node/focus/spell_eater/size/1
execute if score @s weapons.a.spell_eater_count matches 2 run function weapons:node/focus/spell_eater/size/2
execute if score @s weapons.a.spell_eater_count matches 3 run function weapons:node/focus/spell_eater/size/3
execute if score @s weapons.a.spell_eater_count matches 4 run function weapons:node/focus/spell_eater/size/4
playsound minecraft:entity.generic.eat player @a ~ ~ ~ 0.7 0.7
