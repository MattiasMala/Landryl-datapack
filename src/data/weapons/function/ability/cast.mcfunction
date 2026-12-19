# As a player with a weapon of the right category in the hand (weapons:ability/<category>/<key>):
# casts the ability #ability (its number, module weapons:abilities). The ability is asked for
# here (weapons.cast) and starts on the next tick, with the other things of the tick
# (weapons:ability/queued, run by weapons:ability/tick before the attacks): whatever asked for
# it, a click in the chat or a function, it starts at the same point of a tick, so its ticks
# and the pushes it gives are the same. While an attack still has something to do
# (weapons.busy) it waits for it, CAST_BUFFER ticks at most. Nothing is asked for while another
# ability goes on (a channel). The key that asked for it (#key: 0 none, 1-3 the slots, 4 Shift;
# weapons:ability/slot/<n>) is kept with it: it is what keeps a channel up.
from landryl.abilities import CAST_BUFFER

execute if entity @s[gamemode=spectator] run return 0
execute if score @s weapons.channel matches 1.. run return 0
scoreboard players operation @s weapons.cast = #ability weapons.calc
scoreboard players operation @s weapons.cast_real = #cast_real weapons.calc
scoreboard players operation @s weapons.cast_key = #key weapons.calc
scoreboard players set #key weapons.calc 0
scoreboard players set @s weapons.cast_t CAST_BUFFER
return 1

# As a player with an ability asked for, every tick, at their position.
function weapons:ability/queued:
    execute unless score @s weapons.busy matches 1.. run return run function weapons:ability/unqueue
    scoreboard players remove @s weapons.cast_t 1
    execute if score @s weapons.cast_t matches ..0 run scoreboard players set @s weapons.cast 0

function weapons:ability/unqueue:
    scoreboard players operation #ability weapons.calc = @s weapons.cast
    scoreboard players operation #cast_real weapons.calc = @s weapons.cast_real
    scoreboard players operation #cast.key weapons.calc = @s weapons.cast_key
    scoreboard players set @s weapons.cast 0
    return run function weapons:ability/start
