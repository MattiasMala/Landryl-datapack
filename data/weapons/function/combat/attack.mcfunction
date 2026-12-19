execute unless score @s weapons.attack matches 1.. run return 0
execute if score @s weapons.busy matches 1.. run return 0
execute if score @s weapons.channel matches 1.. run return 0
function weapons:move/defaults
execute if score @s weapons.attack matches 4 if predicate weapons:sneaking if score @s weapons.node.gladius.guard_stance matches 1.. run return run function weapons:move/start/gladius_guard
execute if score @s weapons.cooldown matches 1.. run return 0
execute if score @s weapons.attack matches 1 run return run function weapons:move/focus/attack
execute if score @s weapons.attack matches 2 run return run function weapons:move/telum/attack
execute if score @s weapons.attack matches 3 run return run function weapons:move/acies/attack
execute if score @s weapons.attack matches 4 run return run function weapons:move/gladius/attack
execute if score @s weapons.attack matches 5 run return run function weapons:move/gravis/attack
execute if score @s weapons.attack matches 6 run return run function weapons:move/hasta/attack
