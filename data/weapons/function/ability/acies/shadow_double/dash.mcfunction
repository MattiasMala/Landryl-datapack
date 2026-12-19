scoreboard players remove @s weapons.a.double_dash 1
scoreboard players operation #me weapons.calc = @s weapons.t.a
execute rotated ~ 0 positioned ^ ^ ^1 if block ~ ~ ~ #weapons:passable if block ~ ~1 ~ #weapons:passable run tp @s ~ ~ ~ ~ ~
execute at @s run function weapons:ability/acies/shadow_double/dash_cut
execute if score @s weapons.a.double_dash matches ..0 at @s run function weapons:ability/acies/shadow_double/dash_done
