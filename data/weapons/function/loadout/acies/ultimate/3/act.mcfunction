execute unless score @s weapons.node.acies.nightfall matches 1.. run return 0
execute if score @s weapons.picked matches 3503 run return run scoreboard players set @s weapons.picked 0
execute if score @s weapons.picked matches 3014 run return run function weapons:loadout/acies/use/3/chosen
scoreboard players set @s weapons.picked 3503
