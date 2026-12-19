function weapons:instance/next_uid
scoreboard players operation #uid.chest weapons.calc = #last_uid weapons.calc
execute store result storage weapons:tmp uid int 1 run scoreboard players get #last_uid weapons.calc
item modify entity @s armor.chest weapons:instance/uid
