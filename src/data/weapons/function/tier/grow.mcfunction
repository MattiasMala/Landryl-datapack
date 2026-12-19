# #count < #slots: one more empty substat slot, until there are #slots.
execute unless score #count weapons.calc < #slots weapons.calc run return 0
data modify storage weapons:tmp instance.stats append value {}
scoreboard players add #count weapons.calc 1
function weapons:tier/grow
