execute if score @s weapons.picked matches 1011 run return run scoreboard players set @s weapons.slot.focus.1 0
execute if score @s weapons.picked matches 1012 run return run scoreboard players set @s weapons.slot.focus.2 0
execute if score @s weapons.picked matches 1013 run return run scoreboard players set @s weapons.slot.focus.3 0
execute if score @s weapons.picked matches 1101 run return run function weapons:loadout/focus/take/1
execute if score @s weapons.picked matches 1102 run return run function weapons:loadout/focus/take/2
execute if score @s weapons.picked matches 1103 run return run function weapons:loadout/focus/take/3
execute if score @s weapons.picked matches 1104 run return run function weapons:loadout/focus/take/4
execute if score @s weapons.picked matches 1105 run return run function weapons:loadout/focus/take/5
execute if score @s weapons.picked matches 1106 run return run function weapons:loadout/focus/take/6
execute if score @s weapons.picked matches 1107 run return run function weapons:loadout/focus/take/7
execute if score @s weapons.picked matches 1108 run return run function weapons:loadout/focus/take/8
execute if score @s weapons.picked matches 1109 run return run function weapons:loadout/focus/take/9
title @s actionbar {text: "Choose a slot (or an ability in one) first, then Empty.", color: "gray"}
