execute if score @s weapons.picked matches 2011 run return run scoreboard players set @s weapons.slot.telum.1 0
execute if score @s weapons.picked matches 2012 run return run scoreboard players set @s weapons.slot.telum.2 0
execute if score @s weapons.picked matches 2013 run return run scoreboard players set @s weapons.slot.telum.3 0
execute if score @s weapons.picked matches 2101 run return run function weapons:loadout/telum/take/1
execute if score @s weapons.picked matches 2102 run return run function weapons:loadout/telum/take/2
execute if score @s weapons.picked matches 2103 run return run function weapons:loadout/telum/take/3
execute if score @s weapons.picked matches 2104 run return run function weapons:loadout/telum/take/4
execute if score @s weapons.picked matches 2105 run return run function weapons:loadout/telum/take/5
execute if score @s weapons.picked matches 2106 run return run function weapons:loadout/telum/take/6
execute if score @s weapons.picked matches 2107 run return run function weapons:loadout/telum/take/7
execute if score @s weapons.picked matches 2108 run return run function weapons:loadout/telum/take/8
execute if score @s weapons.picked matches 2109 run return run function weapons:loadout/telum/take/9
title @s actionbar {text: "Choose a slot (or an ability in one) first, then Empty.", color: "gray"}
