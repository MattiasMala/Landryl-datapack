execute as @e[distance=..48, type=!#weapons:not_target, type=!player] if score @s weapons.a.spree_cut = #me weapons.calc run scoreboard players set @s weapons.a.spree_cut 0
execute as @e[distance=..9, type=!#weapons:not_target, type=!player] if score @s weapons.a.spree_last = #me weapons.calc run tag @s add weapons.unway
tag @e[tag=weapons.unway] add weapons.cut
tag @e[distance=..8, type=!#weapons:not_target, type=!player, tag=!weapons.thing, tag=!weapons.companion, tag=!weapons.cut] add weapons.near
tag @e[type=minecraft:armor_stand, tag=weapons.near, tag=!weapons.dummy] remove weapons.near
tag @e[tag=weapons.near] add weapons.sighting
execute positioned ~ ~1 ~ if predicate weapons:free as @e[tag=weapons.sighting] run function weapons:terrain/sight/check
execute as @e[tag=weapons.sighting] run function weapons:terrain/sight/check
tag @e[tag=weapons.unseen] remove weapons.near
tag @e[tag=weapons.unseen] remove weapons.unseen
tag @e[tag=weapons.near, sort=nearest, limit=1] add weapons.aim
tag @e[tag=weapons.near] remove weapons.near
tag @e[tag=weapons.cut] remove weapons.cut
execute unless entity @e[tag=weapons.aim] run return 0
function weapons:ability/acies/killing_spree/try
