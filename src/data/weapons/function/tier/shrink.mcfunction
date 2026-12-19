# #count > #slots: the last substat slot goes, until there are #slots.
execute unless score #count weapons.calc > #slots weapons.calc run return 0
data remove storage weapons:tmp instance.stats[-1]
scoreboard players remove #count weapons.calc 1
function weapons:tier/shrink
