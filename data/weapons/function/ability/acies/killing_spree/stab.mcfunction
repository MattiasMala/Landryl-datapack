execute positioned ~ ~1 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/25
execute as @e[distance=..48, type=!#weapons:not_target, type=!player] if score @s weapons.a.spree_last = #me weapons.calc run scoreboard players set @s weapons.a.spree_last 0
scoreboard players operation @e[tag=weapons.aim] weapons.a.spree_cut = #me weapons.calc
scoreboard players operation @e[tag=weapons.aim] weapons.a.spree_last = #me weapons.calc
tag @e[tag=weapons.aim] add weapons.target
function weapons:move/defaults
scoreboard players set #cool weapons.calc 0
function weapons:move/start/acies_spree
scoreboard players set #s.factor weapons.calc 1000
scoreboard players set #s.push weapons.calc 0
function weapons:combat/strike
execute at @e[tag=weapons.struck] positioned ~ ~1 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/26
playsound minecraft:entity.player.attack.crit player @a ~ ~ ~ 0.8 1.5
execute at @e[tag=weapons.struck, sort=nearest, limit=1] run function weapons:impact/hit/9
execute at @s positioned ~ ~1 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/25
tag @e[tag=weapons.aim] remove weapons.aim
