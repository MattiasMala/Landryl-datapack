# As a player holding the attack button (right click) with a weapon, every tick, at their
# position: when nothing prevents it, the weapon's category starts a move
# (weapons:move/<category>/attack). A move is an animation of the weapon and what it does at
# given ticks: the hit, a projectile (docs/combat, landryl/moves.py).
# Nothing starts while a move still has something to do (weapons.busy) or while the cooldown of
# the last attack runs (weapons.cooldown, set by weapons:move/cooldown).
from weapons:moves import owned
from landryl.combat import ATTACKS

GLADIUS = ATTACKS["gladius"]
GUARD_STANCE = owned("gladius", "guard_stance")

execute unless score @s weapons.attack matches 1.. run return 0
execute if score @s weapons.busy matches 1.. run return 0
# an ability that is kept up with the attack button is in progress (weapons:ability/channel)
execute if score @s weapons.channel matches 1.. run return 0
function weapons:move/defaults
# Guard Stance (weapons:move/gladius/attack): the guard goes up at once, whatever the cooldown
execute if score @s weapons.attack matches (GLADIUS) if predicate weapons:sneaking if score @s GUARD_STANCE matches 1.. run return run function weapons:move/start/gladius_guard
execute if score @s weapons.cooldown matches 1.. run return 0
for category_name, attack_kind in ATTACKS.items():
    execute if score @s weapons.attack matches (attack_kind) run return run function f"weapons:move/{category_name}/attack"
