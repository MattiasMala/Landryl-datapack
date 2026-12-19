execute if score @s weapons.picked matches 6011 run return run scoreboard players set @s weapons.slot.hasta.1 0
execute if score @s weapons.picked matches 6012 run return run scoreboard players set @s weapons.slot.hasta.2 0
execute if score @s weapons.picked matches 6013 run return run scoreboard players set @s weapons.slot.hasta.3 0
execute if score @s weapons.picked matches 6101 run return run function weapons:loadout/hasta/take/1
execute if score @s weapons.picked matches 6102 run return run function weapons:loadout/hasta/take/2
execute if score @s weapons.picked matches 6103 run return run function weapons:loadout/hasta/take/3
execute if score @s weapons.picked matches 6104 run return run function weapons:loadout/hasta/take/4
execute if score @s weapons.picked matches 6105 run return run function weapons:loadout/hasta/take/5
execute if score @s weapons.picked matches 6106 run return run function weapons:loadout/hasta/take/6
execute if score @s weapons.picked matches 6107 run return run function weapons:loadout/hasta/take/7
execute if score @s weapons.picked matches 6108 run return run function weapons:loadout/hasta/take/8
execute if score @s weapons.picked matches 6109 run return run function weapons:loadout/hasta/take/9
title @s actionbar {text: "Choose a slot (or an ability in one) first, then Empty.", color: "gray"}
