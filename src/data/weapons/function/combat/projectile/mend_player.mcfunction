# As a player, or a pet, summon or image, a healing projectile touches (#mend: the heal, hundredths of the 20 vanilla HP;
# #mend_serial: the number of the projectile): healed, once by each projectile.
execute if score @s weapons.mended = #mend_serial weapons.calc run return 0
scoreboard players operation @s weapons.mended = #mend_serial weapons.calc
scoreboard players operation #delta weapons.calc = #mend weapons.calc
function weapons:health/heal
playsound minecraft:block.amethyst_block.chime player @a ~ ~ ~ 0.6 1.6
