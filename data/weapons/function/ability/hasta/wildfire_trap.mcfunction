execute unless score @s weapons.node.hasta.wildfire_trap matches 1.. run return run title @s actionbar {text: "Wildfire Trap is not unlocked in your Hasta skill tree.", color: "red"}
execute unless score @s weapons.attack matches 6 run return run title @s actionbar {text: "Hold a weapon of the Hasta category to cast Wildfire Trap.", color: "red"}
execute if score @s weapons.channel matches 1.. if score @s weapons.casting matches 50 run return run function weapons:ability/channel/key
execute if score @s weapons.cd.hasta.wildfire_trap matches 1.. unless entity @s[gamemode=creative] run return run title @s actionbar {text: "Wildfire Trap is not ready yet.", color: "red"}
scoreboard players set #cast_real weapons.calc 1
scoreboard players set #ability weapons.calc 50
return run function weapons:ability/cast
