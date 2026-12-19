execute unless score #s.count weapons.calc matches 1.. run return 0
scoreboard players set #delta weapons.calc 60
scoreboard players operation #delta weapons.calc *= #s.count weapons.calc
function weapons:ability/efficiency/own/delta
function weapons:health/heal
execute positioned ~ ~1 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/200
