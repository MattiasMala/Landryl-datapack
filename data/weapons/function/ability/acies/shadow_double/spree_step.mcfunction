execute positioned ~ ~1 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/48
execute at @e[type=minecraft:marker, tag=weapons.way.end, limit=1] anchored eyes run tp @s ~ ~ ~ facing entity @e[tag=weapons.prey, limit=1] eyes
function weapons:move/way/done
scoreboard players operation @e[tag=weapons.prey] weapons.a.double_spree_cut = #me weapons.calc
function weapons:ability/acies/shadow_double/spree_land
execute at @s positioned ~ ~1 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/48
