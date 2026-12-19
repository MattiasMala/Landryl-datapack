scoreboard players operation #id weapons.calc = @s weapons.streak_id
execute as @e[type=!#weapons:not_target, type=!player, distance=..8] if score @s weapons.eid = #id weapons.calc run tag @s add weapons.aim
function weapons:move/behind
execute if score #way weapons.calc matches 1 run playsound minecraft:entity.enderman.teleport player @a ~ ~ ~ 0.4 1.8
execute if score #way weapons.calc matches 1 run function weapons:node/acies/one_by_one/stepped
execute unless entity @s[distance=..0.1] positioned ~ ~1 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/62
execute unless entity @s[distance=..0.1] at @s positioned ~ ~1 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/62
tag @e[tag=weapons.aim] remove weapons.aim
