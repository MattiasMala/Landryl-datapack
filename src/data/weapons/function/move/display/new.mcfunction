# As a player, at their position: a new display at the eyes, holding a copy of the held weapon.
# The display has no lead on its first tick (weapons:move/display/follow).
from landryl.moves import DISPLAY_LIFE

execute unless items entity @s weapon.mainhand *[minecraft:custom_data~{weapon: {}}] run return 0
tag @s add weapons.holder
execute anchored eyes positioned ^ ^ ^ summon minecraft:item_display run function weapons:move/display/setup
tag @s remove weapons.holder
scoreboard players set @e[type=minecraft:item_display, tag=weapons.mine] weapons.life DISPLAY_LIFE
function weapons:move/display/eyes
scoreboard players operation @s weapons.px = #x weapons.calc
scoreboard players operation @s weapons.py = #y weapons.calc
scoreboard players operation @s weapons.pz = #z weapons.calc
