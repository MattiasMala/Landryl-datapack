execute unless score @s weapons.node.gladius.bladestorm matches 1.. run return run title @s actionbar {text: "Bladestorm is not unlocked in your Gladius skill tree.", color: "red"}
execute unless score @s weapons.attack matches 4 run return run title @s actionbar {text: "Hold a weapon of the Gladius category to cast Bladestorm.", color: "red"}
execute if score @s weapons.channel matches 1.. if score @s weapons.casting matches 34 run return run function weapons:ability/channel/key
execute unless score @s weapons.ultimate.gladius matches 1 run return run title @s actionbar {text: "Bladestorm is not the ultimate in use: choose it with G.", color: "red"}
execute unless score @s weapons.super matches 100000.. unless entity @s[gamemode=creative] run return run title @s actionbar {text: "Your super is not full: Bladestorm has to wait.", color: "red"}
scoreboard players set #cast_real weapons.calc 1
scoreboard players set #ability weapons.calc 34
return run function weapons:ability/cast
