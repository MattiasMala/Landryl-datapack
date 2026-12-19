execute if score #s.count weapons.calc matches 0 run return run scoreboard players set @s weapons.streak 0
execute unless entity @e[tag=weapons.struck, limit=1] run return run scoreboard players set @s weapons.streak 0
execute as @e[tag=weapons.struck, limit=1] unless score @s weapons.eid matches 1.. run function weapons:move/new_eid
scoreboard players operation #id weapons.calc = @e[tag=weapons.struck, limit=1] weapons.eid
execute unless score @s weapons.streak_id = #id weapons.calc run scoreboard players set @s weapons.streak 0
scoreboard players operation @s weapons.streak_id = #id weapons.calc
scoreboard players add @s weapons.streak 1
execute if score @s weapons.streak matches 3 run function weapons:move/acies/primed
