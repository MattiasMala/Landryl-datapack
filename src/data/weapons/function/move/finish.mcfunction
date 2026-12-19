# As a player: the move in progress is over. The display stays LINGER_TICKS more in its last
# pose (weapons:move/linger), so an attack that follows goes on from it.
from landryl.moves import LINGER_TICKS

scoreboard players set @s weapons.move 0
scoreboard players set @s weapons.linger LINGER_TICKS
