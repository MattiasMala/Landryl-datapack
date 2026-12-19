execute unless score @s weapons.node.telum.call_wolf matches 1.. run return run title @s actionbar {text: "Call Wolf is not unlocked in your Telum skill tree.", color: "red"}
execute unless score @s weapons.attack matches 2 run return run title @s actionbar {text: "Hold a weapon of the Telum category to cast Call Wolf.", color: "red"}
execute if score @s weapons.channel matches 1.. if score @s weapons.casting matches 64 run return run function weapons:ability/channel/key
execute if score @s weapons.cd.telum.call_wolf matches 1.. unless entity @s[gamemode=creative] run return run title @s actionbar {text: "Call Wolf is not ready yet.", color: "red"}
scoreboard players set #cast_real weapons.calc 1
scoreboard players set #ability weapons.calc 64
return run function weapons:ability/cast
