execute if score @s weapons.picked matches 4011 run return run scoreboard players set @s weapons.slot.gladius.1 0
execute if score @s weapons.picked matches 4012 run return run scoreboard players set @s weapons.slot.gladius.2 0
execute if score @s weapons.picked matches 4013 run return run scoreboard players set @s weapons.slot.gladius.3 0
execute if score @s weapons.picked matches 4101 run return run function weapons:loadout/gladius/take/1
execute if score @s weapons.picked matches 4102 run return run function weapons:loadout/gladius/take/2
execute if score @s weapons.picked matches 4103 run return run function weapons:loadout/gladius/take/3
execute if score @s weapons.picked matches 4104 run return run function weapons:loadout/gladius/take/4
execute if score @s weapons.picked matches 4105 run return run function weapons:loadout/gladius/take/5
execute if score @s weapons.picked matches 4106 run return run function weapons:loadout/gladius/take/6
execute if score @s weapons.picked matches 4107 run return run function weapons:loadout/gladius/take/7
execute if score @s weapons.picked matches 4108 run return run function weapons:loadout/gladius/take/8
execute if score @s weapons.picked matches 4109 run return run function weapons:loadout/gladius/take/9
title @s actionbar {text: "Choose a slot (or an ability in one) first, then Empty.", color: "gray"}
