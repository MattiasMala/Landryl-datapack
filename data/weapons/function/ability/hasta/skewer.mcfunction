execute unless score @s weapons.node.hasta.skewer matches 1.. run return run title @s actionbar {text: "Skewer is not unlocked in your Hasta skill tree.", color: "red"}
execute unless score @s weapons.attack matches 6 run return run title @s actionbar {text: "Hold a weapon of the Hasta category to cast Skewer.", color: "red"}
execute if score @s weapons.channel matches 1.. if score @s weapons.casting matches 58 run return run function weapons:ability/channel/key
execute unless score @s weapons.ultimate.hasta matches 1 run return run title @s actionbar {text: "Skewer is not the ultimate in use: choose it with G.", color: "red"}
execute unless score @s weapons.super matches 100000.. unless entity @s[gamemode=creative] run return run title @s actionbar {text: "Your super is not full: Skewer has to wait.", color: "red"}
scoreboard players set #cast_real weapons.calc 1
scoreboard players set #ability weapons.calc 58
return run function weapons:ability/cast
