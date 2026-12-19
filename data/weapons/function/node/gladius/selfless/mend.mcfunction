scoreboard players operation #heal weapons.calc = #selfless.heal weapons.calc
function weapons:health/mend
execute positioned ~ ~1 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/128
