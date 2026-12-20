tag @e[distance=..8, type=!#weapons:not_target, type=!player, type=!minecraft:armor_stand, tag=!weapons.thing, tag=!weapons.companion] add weapons.near
tag @e[distance=..8, type=minecraft:armor_stand, tag=weapons.dummy] add weapons.near
tag @e[tag=weapons.near] add weapons.sighting
execute positioned ~ ~1 ~ if predicate weapons:free as @e[tag=weapons.sighting] run function weapons:terrain/sight/check
execute as @e[tag=weapons.sighting] run function weapons:terrain/sight/check
tag @e[tag=weapons.unseen] remove weapons.near
tag @e[tag=weapons.unseen] remove weapons.unseen
scoreboard players set #near weapons.calc 0
execute if entity @e[tag=weapons.near] run scoreboard players set #near weapons.calc 1
tag @e[tag=weapons.near] remove weapons.near
execute if score #near weapons.calc matches 0 run return run function weapons:ability/acies/killing_spree/none
scoreboard players set @s weapons.a.spree 60
scoreboard players operation #me weapons.calc = @s weapons.pid
execute as @e[distance=..48, type=!#weapons:not_target, type=!player] if score @s weapons.a.spree_cut = #me weapons.calc run scoreboard players set @s weapons.a.spree_cut 0
execute as @e[distance=..48, type=!#weapons:not_target, type=!player] if score @s weapons.a.spree_last = #me weapons.calc run scoreboard players set @s weapons.a.spree_last 0
playsound minecraft:entity.illusioner.prepare_mirror player @a ~ ~ ~ 0.8 1.4
function weapons:impact/hit/8
