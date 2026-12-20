scoreboard players set #delta weapons.calc 80
function weapons:health/heal
execute positioned ~ ~1 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/94
playsound minecraft:block.amethyst_block.chime player @a ~ ~ ~ 0.8 1.2
