scoreboard players operation #t weapons.calc = @s weapons.a.double_spree
scoreboard players remove @s weapons.a.double_spree 1
scoreboard players set #n weapons.calc 6
scoreboard players operation #t weapons.calc %= #n weapons.calc
execute unless score #t weapons.calc matches 0 run return 0
scoreboard players operation #me weapons.calc = @s weapons.t.a
execute as @e[distance=..9, type=!#weapons:not_target, type=!player] if score @s weapons.a.double_spree_cut = #me weapons.calc run tag @s add weapons.cut
tag @e[distance=..8, type=!#weapons:not_target, type=!player, tag=!weapons.thing, tag=!weapons.companion, tag=!weapons.cut] add weapons.near
tag @e[type=minecraft:armor_stand, tag=weapons.near, tag=!weapons.dummy] remove weapons.near
tag @e[tag=weapons.near] add weapons.sighting
execute positioned ~ ~1 ~ if predicate weapons:free as @e[tag=weapons.sighting] run function weapons:terrain/sight/check
execute as @e[tag=weapons.sighting] run function weapons:terrain/sight/check
tag @e[tag=weapons.unseen] remove weapons.near
tag @e[tag=weapons.unseen] remove weapons.unseen
tag @e[tag=weapons.near, sort=nearest, limit=1] add weapons.prey
tag @e[tag=weapons.near] remove weapons.near
tag @e[tag=weapons.cut] remove weapons.cut
execute unless entity @e[tag=weapons.prey] run function weapons:ability/acies/shadow_double/spree_round
execute if entity @e[tag=weapons.prey] run function weapons:ability/acies/shadow_double/spree_stab
tag @e[tag=weapons.prey] remove weapons.prey
