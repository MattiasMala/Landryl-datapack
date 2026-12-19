execute if score @s weapons.picked matches 3011 run return run scoreboard players set @s weapons.slot.acies.1 0
execute if score @s weapons.picked matches 3012 run return run scoreboard players set @s weapons.slot.acies.2 0
execute if score @s weapons.picked matches 3013 run return run scoreboard players set @s weapons.slot.acies.3 0
execute if score @s weapons.picked matches 3101 run return run function weapons:loadout/acies/take/1
execute if score @s weapons.picked matches 3102 run return run function weapons:loadout/acies/take/2
execute if score @s weapons.picked matches 3103 run return run function weapons:loadout/acies/take/3
execute if score @s weapons.picked matches 3104 run return run function weapons:loadout/acies/take/4
execute if score @s weapons.picked matches 3105 run return run function weapons:loadout/acies/take/5
execute if score @s weapons.picked matches 3106 run return run function weapons:loadout/acies/take/6
execute if score @s weapons.picked matches 3107 run return run function weapons:loadout/acies/take/7
execute if score @s weapons.picked matches 3108 run return run function weapons:loadout/acies/take/8
execute if score @s weapons.picked matches 3109 run return run function weapons:loadout/acies/take/9
title @s actionbar {text: "Choose a slot (or an ability in one) first, then Empty.", color: "gray"}
