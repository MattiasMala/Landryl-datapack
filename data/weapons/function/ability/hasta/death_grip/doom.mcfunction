execute unless score @s weapons.a.gripped.by = #p.owner weapons.calc run return 0
execute if score #hit_crit weapons.calc matches 0 run function weapons:ability/crit
scoreboard players set @s weapons.a.gripped 1
