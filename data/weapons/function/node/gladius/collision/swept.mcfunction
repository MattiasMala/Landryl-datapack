execute unless score @s weapons.attack matches 4 run return 0
execute unless score #s.count weapons.calc matches 1.. run return 0
execute unless score #p.knockback weapons.calc matches 1.. run return 0
scoreboard players set @e[tag=weapons.struck] weapons.a.collision_watch 8
scoreboard players operation @e[tag=weapons.struck] weapons.a.collision_watch.by = @s weapons.pid
tag @e[tag=weapons.struck] add weapons.marked
scoreboard players operation @e[tag=weapons.struck] weapons.a.collision_main = #p.main weapons.calc
