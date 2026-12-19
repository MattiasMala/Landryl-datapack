execute as @e[distance=..48, type=!#weapons:not_target, type=!player] if score @s weapons.a.double_spree_last = #me weapons.calc run scoreboard players set @s weapons.a.double_spree_last 0
scoreboard players operation @e[tag=weapons.prey] weapons.a.double_spree_last = #me weapons.calc
tag @s add weapons.copying
tag @e[tag=weapons.prey, limit=1] add weapons.target
execute as @a[tag=weapons.master, limit=1] at @e[tag=weapons.copying, limit=1] anchored eyes facing entity @e[tag=weapons.prey, limit=1] eyes run function weapons:ability/acies/shadow_double/spree_hit
tag @s remove weapons.copying
