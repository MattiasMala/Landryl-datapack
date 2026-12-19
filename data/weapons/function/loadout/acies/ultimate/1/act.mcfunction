execute unless score @s weapons.node.acies.death_sentence matches 1.. run return 0
execute if score @s weapons.picked matches 3501 run return run scoreboard players set @s weapons.picked 0
execute if score @s weapons.picked matches 3014 run return run function weapons:loadout/acies/use/1/chosen
scoreboard players set @s weapons.picked 3501
