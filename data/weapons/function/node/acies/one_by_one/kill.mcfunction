execute unless score @s weapons.a.one_by_one matches 1.. run return 0
execute unless score @s weapons.node.acies.one_by_one matches 1.. run return 0
execute unless score @s weapons.attack matches 3 run return 0
scoreboard players set @s weapons.a.one_by_one 0
scoreboard players set @s weapons.cd.acies.shadowstep 0
execute positioned ~ ~1.2 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/63
playsound minecraft:entity.enderman.teleport player @a ~ ~ ~ 0.5 1.9
