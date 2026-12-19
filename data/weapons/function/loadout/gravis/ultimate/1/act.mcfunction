execute unless score @s weapons.node.gravis.berserk matches 1.. run return 0
execute if score @s weapons.picked matches 5501 run return run scoreboard players set @s weapons.picked 0
execute if score @s weapons.picked matches 5014 run return run function weapons:loadout/gravis/use/1/chosen
scoreboard players set @s weapons.picked 5501
