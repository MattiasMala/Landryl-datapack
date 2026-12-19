execute unless score @s weapons.node.gladius.sunder matches 1.. run return run title @s actionbar {text: "Sunder is not unlocked in your Gladius skill tree.", color: "red"}
execute unless score @s weapons.attack matches 4 run return run title @s actionbar {text: "Hold a weapon of the Gladius category to cast Sunder.", color: "red"}
execute if score @s weapons.channel matches 1.. if score @s weapons.casting matches 27 run return run function weapons:ability/channel/key
execute if score @s weapons.cd.gladius.sunder matches 1.. unless entity @s[gamemode=creative] run return run title @s actionbar {text: "Sunder is not ready yet.", color: "red"}
scoreboard players set #cast_real weapons.calc 1
scoreboard players set #ability weapons.calc 27
return run function weapons:ability/cast
