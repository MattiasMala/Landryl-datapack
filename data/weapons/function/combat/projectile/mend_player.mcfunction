execute if score @s weapons.mended = #mend_serial weapons.calc run return 0
scoreboard players operation @s weapons.mended = #mend_serial weapons.calc
scoreboard players operation #delta weapons.calc = #mend weapons.calc
function weapons:health/heal
playsound minecraft:block.amethyst_block.chime player @a ~ ~ ~ 0.6 1.6
