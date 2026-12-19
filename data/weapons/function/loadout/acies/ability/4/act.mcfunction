execute unless score @s weapons.node.acies.blade_flurry matches 1.. run return 0
execute if score @s weapons.picked matches 3104 run return run scoreboard players set @s weapons.picked 0
execute if score @s weapons.picked matches 3011 run return run function weapons:loadout/acies/put/1/4
execute if score @s weapons.picked matches 3012 run return run function weapons:loadout/acies/put/2/4
execute if score @s weapons.picked matches 3013 run return run function weapons:loadout/acies/put/3/4
scoreboard players set @s weapons.picked 3104
