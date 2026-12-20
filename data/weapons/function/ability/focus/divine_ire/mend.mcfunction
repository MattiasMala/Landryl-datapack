scoreboard players operation #delta weapons.calc = #ire weapons.calc
function weapons:health/heal
execute positioned ~ ~1 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/98
