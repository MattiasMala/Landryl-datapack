execute unless score @s weapons.a.night.by = #p.owner weapons.calc run return 0
execute if score #hit_crit weapons.calc matches 0 run function weapons:ability/crit
scoreboard players operation @s weapons.a.night_used = #p.owner weapons.calc
scoreboard players set @s weapons.a.night 0
execute positioned ~ ~1 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/16
function weapons:impact/hit/6
