execute unless entity @e[tag=weapons.mirror] run return 0
execute as @e[tag=weapons.mirroring, limit=1] run function weapons:ability/acies/shadow_double/repeat/death_sentence/nested_execute_0
scoreboard players set @e[tag=weapons.mirror] weapons.a.d_sentenced 160
scoreboard players operation @e[tag=weapons.mirror] weapons.a.d_sentenced.by = @s weapons.pid
tag @e[tag=weapons.mirror] add weapons.marked
scoreboard players set @e[tag=weapons.mirror] weapons.a.d_sentence_sum 0
execute at @e[tag=weapons.mirroring, limit=1] run function weapons:ability/acies/shadow_double/repeat/death_sentence/nested_execute_2
