scoreboard players set #delta weapons.calc 200
function weapons:ability/efficiency/delta
function weapons:health/heal
execute positioned ~ ~1 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/89
