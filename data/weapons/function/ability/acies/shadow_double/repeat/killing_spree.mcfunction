scoreboard players operation #me weapons.calc = @e[tag=weapons.mirroring, limit=1] weapons.t.a
execute at @e[tag=weapons.mirroring, limit=1] as @e[distance=..48, type=!#weapons:not_target, type=!player] if score @s weapons.a.double_spree_cut = #me weapons.calc run scoreboard players set @s weapons.a.double_spree_cut 0
execute at @e[tag=weapons.mirroring, limit=1] as @e[distance=..48, type=!#weapons:not_target, type=!player] if score @s weapons.a.double_spree_last = #me weapons.calc run scoreboard players set @s weapons.a.double_spree_last 0
scoreboard players set @e[tag=weapons.mirroring] weapons.a.double_spree 60
execute at @e[tag=weapons.mirroring, limit=1] run function weapons:ability/acies/shadow_double/repeat/killing_spree/nested_execute_0
