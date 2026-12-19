execute unless score @s weapons.a.pinned_crit.by = #p.owner weapons.calc run return 0
scoreboard players set @s weapons.a.pinned_crit 0
execute if score #hit_crit weapons.calc matches 0 run function weapons:ability/crit
execute positioned ~ ~1 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/51
