execute if score @s weapons.picked matches 3014 run return run scoreboard players set @s weapons.picked 0
execute if score @s weapons.picked matches 3501 run return run function weapons:loadout/acies/use/1/chosen
execute if score @s weapons.picked matches 3502 run return run function weapons:loadout/acies/use/2/chosen
execute if score @s weapons.picked matches 3503 run return run function weapons:loadout/acies/use/3/chosen
scoreboard players set @s weapons.picked 3014
