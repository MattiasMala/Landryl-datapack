execute unless score @s weapons.node.gladius.avenging_wrath matches 1.. run return run title @s actionbar {text: "Avenging Wrath is not unlocked in your Gladius skill tree.", color: "red"}
execute unless score @s weapons.attack matches 4 run return run title @s actionbar {text: "Hold a weapon of the Gladius category to cast Avenging Wrath.", color: "red"}
execute if score @s weapons.channel matches 1.. if score @s weapons.casting matches 35 run return run function weapons:ability/channel/key
execute unless score @s weapons.ultimate.gladius matches 2 run return run title @s actionbar {text: "Avenging Wrath is not the ultimate in use: choose it with G.", color: "red"}
execute unless score @s weapons.super matches 100000.. unless entity @s[gamemode=creative] run return run title @s actionbar {text: "Your super is not full: Avenging Wrath has to wait.", color: "red"}
scoreboard players set #cast_real weapons.calc 1
scoreboard players set #ability weapons.calc 35
return run function weapons:ability/cast
