scoreboard players set #p.pet weapons.calc 0
execute if entity @s[tag=weapons.master] run scoreboard players set #p.pet weapons.calc 2
execute if score #pet.next weapons.calc matches 1 run scoreboard players set #p.pet weapons.calc 1
scoreboard players set #pet.next weapons.calc 0
