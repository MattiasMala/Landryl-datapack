execute unless score #p.pet weapons.calc matches 1 run return 0
execute unless score @s weapons.a.tracked_first matches 1 run return 0
execute unless score @s weapons.a.tracked.by = #p.owner weapons.calc run return 0
scoreboard players set @s weapons.a.tracked_first 0
execute if score #hit_crit weapons.calc matches 0 run function weapons:ability/crit
