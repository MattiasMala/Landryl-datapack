execute store result score #t weapons.calc run time query gametime
scoreboard players add #t weapons.calc 400
execute store result entity @s anger_end_time long 1 run scoreboard players get #t weapons.calc
data modify entity @s angry_at set from entity @e[tag=weapons.prey, limit=1] UUID
