execute if score @s weapons.picked matches 5011 run return run scoreboard players set @s weapons.slot.gravis.1 0
execute if score @s weapons.picked matches 5012 run return run scoreboard players set @s weapons.slot.gravis.2 0
execute if score @s weapons.picked matches 5013 run return run scoreboard players set @s weapons.slot.gravis.3 0
execute if score @s weapons.picked matches 5101 run return run function weapons:loadout/gravis/take/1
execute if score @s weapons.picked matches 5102 run return run function weapons:loadout/gravis/take/2
execute if score @s weapons.picked matches 5103 run return run function weapons:loadout/gravis/take/3
execute if score @s weapons.picked matches 5104 run return run function weapons:loadout/gravis/take/4
execute if score @s weapons.picked matches 5105 run return run function weapons:loadout/gravis/take/5
execute if score @s weapons.picked matches 5106 run return run function weapons:loadout/gravis/take/6
execute if score @s weapons.picked matches 5107 run return run function weapons:loadout/gravis/take/7
execute if score @s weapons.picked matches 5108 run return run function weapons:loadout/gravis/take/8
execute if score @s weapons.picked matches 5109 run return run function weapons:loadout/gravis/take/9
title @s actionbar {text: "Choose a slot (or an ability in one) first, then Empty.", color: "gray"}
