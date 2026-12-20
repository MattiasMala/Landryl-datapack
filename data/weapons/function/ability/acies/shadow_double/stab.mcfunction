scoreboard players set #main weapons.calc 1
function weapons:ability/acies/shadow_double/stab_hit
execute positioned ~ ~1.2 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/18
