execute unless score @s weapons.node.acies.shadowstep matches 1.. run return 0
execute if score @s weapons.picked matches 3107 run return run scoreboard players set @s weapons.picked 0
execute if score @s weapons.picked matches 3011 run return run function weapons:loadout/acies/put/1/7
execute if score @s weapons.picked matches 3012 run return run function weapons:loadout/acies/put/2/7
execute if score @s weapons.picked matches 3013 run return run function weapons:loadout/acies/put/3/7
scoreboard players set @s weapons.picked 3107
