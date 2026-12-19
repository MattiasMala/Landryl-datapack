execute unless score @s weapons.node.focus.smite matches 1.. run return 0
execute if score @s weapons.picked matches 1107 run return run scoreboard players set @s weapons.picked 0
execute if score @s weapons.picked matches 1011 run return run function weapons:loadout/focus/put/1/7
execute if score @s weapons.picked matches 1012 run return run function weapons:loadout/focus/put/2/7
execute if score @s weapons.picked matches 1013 run return run function weapons:loadout/focus/put/3/7
scoreboard players set @s weapons.picked 1107
