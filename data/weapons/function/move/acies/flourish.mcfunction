execute if score @s weapons.node.acies.long_shadow matches 1.. anchored eyes positioned ^ ^ ^ anchored feet run function weapons:move/area/cone_45_5
execute unless score @s weapons.node.acies.long_shadow matches 1.. anchored eyes positioned ^ ^ ^ anchored feet run function weapons:move/area/cone_45_3
scoreboard players set #s.factor weapons.calc 1000
scoreboard players set #s.push weapons.calc 0
function weapons:move/strike
execute if score @s weapons.node.acies.long_shadow matches 1.. positioned ~ ~1.1 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/346
execute unless score @s weapons.node.acies.long_shadow matches 1.. positioned ~ ~1.1 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/347
execute at @e[tag=weapons.struck] positioned ~ ~1 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/348
playsound minecraft:entity.player.attack.sweep player @a ~ ~ ~ 0.8 1.3
