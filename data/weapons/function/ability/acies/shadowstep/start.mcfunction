scoreboard players set #look weapons.calc 20
function weapons:ability/range/aim
scoreboard players set #look.through weapons.calc 0
function weapons:ability/look
execute unless entity @e[tag=weapons.aim] run return run function weapons:ability/acies/shadowstep/none
function weapons:move/behind
execute unless score #way weapons.calc matches 1 run return run function weapons:ability/acies/shadowstep/none
execute positioned ~ ~1 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/15
execute at @s positioned ~ ~1 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/15
function weapons:node/acies/one_by_one/stepped
function weapons:ability/look/done
scoreboard players set @s weapons.a.shadowstep 100
playsound minecraft:entity.enderman.teleport player @a ~ ~ ~ 0.5 1.6
execute at @s run function weapons:impact/hit/6
