execute unless score @s weapons.node.focus.divine_ire matches 1.. run return 0
execute if score @s weapons.picked matches 1109 run return run scoreboard players set @s weapons.picked 0
execute if score @s weapons.picked matches 1011 run return run function weapons:loadout/focus/put/1/9
execute if score @s weapons.picked matches 1012 run return run function weapons:loadout/focus/put/2/9
execute if score @s weapons.picked matches 1013 run return run function weapons:loadout/focus/put/3/9
scoreboard players set @s weapons.picked 1109
