# /function weapons:player/level {level: 50}: the player level (1 to PLAYER_MAX_LEVEL), for now
# set by hand: it gives the base health (100 at level 1, 1000 at the max level).
from landryl.combat import PLAYER_MAX_LEVEL

$scoreboard players set #level weapons.calc $(level)
execute unless score #level weapons.calc matches (1)..(PLAYER_MAX_LEVEL) run return run tellraw @s {text: "The level goes from 1 to 100.", color: "red"}
scoreboard players operation @s weapons.player_level = #level weapons.calc
scoreboard players set @s weapons.held_uid -1
$tellraw @s {text: "Player level $(level).", color: "green"}
