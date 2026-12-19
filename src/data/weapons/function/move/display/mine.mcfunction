# As a player: tags their display weapons.mine (and #me = the player's id) and keeps it alive
# (a display nobody claims for DISPLAY_LIFE ticks is removed, weapons:combat/tick).
from landryl.moves import DISPLAY_LIFE

scoreboard players operation #me weapons.calc = @s weapons.pid
execute as @e[type=minecraft:item_display, tag=weapons.display] if score @s weapons.pid = #me weapons.calc run tag @s add weapons.mine
scoreboard players set @e[type=minecraft:item_display, tag=weapons.mine] weapons.life DISPLAY_LIFE
