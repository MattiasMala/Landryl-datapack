# As a player, in a function of a tick: launched by the preset #launch (landryl/abilities.py
# PRESETS; module weapons:abilities launch). A command cannot set the speed of a player; the
# enchantment weapons:motion on the held weapon can add to it, later in this tick, for the
# player whose weapons.impulse names a preset (weapons:ability/tick clears it the next tick).
# On this tick the lift, which takes the player off the ground; on the next one the push of
# the preset (weapons:ability/launch/push, run by weapons:ability/tick), so that the game slows
# it as it slows a player in the air from its first tick (landryl/abilities.py travel).
from landryl.abilities import PITCH_BAND, impulse_number

LIFT_PRESET = impulse_number("lift")
BAND_OFFSET = 90 + PITCH_BAND // 2  # a pitch of -90 is in the first band

function weapons:ability/launch/clear
scoreboard players set @s weapons.impulse LIFT_PRESET
scoreboard players operation @s weapons.launch = #launch weapons.calc

# As a player launched on the last tick: the push of their preset
function weapons:ability/launch/push:
    function weapons:ability/launch/clear
    scoreboard players operation @s weapons.impulse = @s weapons.launch
    scoreboard players set @s weapons.launch 0

# As a player: the speed the game gave them is cleared. The server keeps the speeds it gave a
# player and adds a new push to what is left of them: a teleport to the very place the player
# is in sets that speed to zero first (and the player's own on their screen), so a push is the
# same whatever came before it. The teleport is to plain coordinates, the only one that does
# it, so through a macro. Y is rounded up by a tenth of a millimetre, never into the ground.
function weapons:ability/launch/clear:
    data modify storage weapons:tmp launch set value {}
    execute store result storage weapons:tmp launch.x double 0.0001 run data get entity @s Pos[0] 10000
    execute store result score #y weapons.calc run data get entity @s Pos[1] 10000
    scoreboard players add #y weapons.calc 1
    execute store result storage weapons:tmp launch.y double 0.0001 run scoreboard players get #y weapons.calc
    execute store result storage weapons:tmp launch.z double 0.0001 run data get entity @s Pos[2] 10000
    function weapons:ability/launch/still with storage weapons:tmp launch

function weapons:ability/launch/still:
    $tp @s $(x) $(y) $(z)

# As a player, #launch the first variant of a level preset: the variant of their pitch
# (landryl/abilities.py pitch_band)
function weapons:ability/launch/band:
    execute store result score #pitch weapons.calc run data get entity @s Rotation[1]
    scoreboard players add #pitch weapons.calc BAND_OFFSET
    scoreboard players set #t weapons.calc PITCH_BAND
    scoreboard players operation #pitch weapons.calc /= #t weapons.calc
    scoreboard players operation #launch weapons.calc += #pitch weapons.calc
