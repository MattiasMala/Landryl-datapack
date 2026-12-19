execute unless score @s weapons.node.acies.puncture matches 1.. run return 0
execute if score @s weapons.picked matches 3101 run return run scoreboard players set @s weapons.picked 0
execute if score @s weapons.picked matches 3011 run return run function weapons:loadout/acies/put/1/1
execute if score @s weapons.picked matches 3012 run return run function weapons:loadout/acies/put/2/1
execute if score @s weapons.picked matches 3013 run return run function weapons:loadout/acies/put/3/1
scoreboard players set @s weapons.picked 3101
