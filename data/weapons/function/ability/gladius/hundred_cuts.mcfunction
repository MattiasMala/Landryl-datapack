execute unless score @s weapons.node.gladius.hundred_cuts matches 1.. run return run title @s actionbar {text: "Hundred Cuts is not unlocked in your Gladius skill tree.", color: "red"}
execute unless score @s weapons.attack matches 4 run return run title @s actionbar {text: "Hold a weapon of the Gladius category to cast Hundred Cuts.", color: "red"}
execute if score @s weapons.channel matches 1.. if score @s weapons.casting matches 36 run return run function weapons:ability/channel/key
execute unless score @s weapons.ultimate.gladius matches 3 run return run title @s actionbar {text: "Hundred Cuts is not the ultimate in use: choose it with G.", color: "red"}
execute unless score @s weapons.super matches 100000.. unless entity @s[gamemode=creative] run return run title @s actionbar {text: "Your super is not full: Hundred Cuts has to wait.", color: "red"}
scoreboard players set #cast_real weapons.calc 1
scoreboard players set #ability weapons.calc 36
return run function weapons:ability/cast
