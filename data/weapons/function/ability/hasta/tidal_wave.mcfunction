execute unless score @s weapons.node.hasta.tidal_wave matches 1.. run return run title @s actionbar {text: "Tidal Wave is not unlocked in your Hasta skill tree.", color: "red"}
execute unless score @s weapons.attack matches 6 run return run title @s actionbar {text: "Hold a weapon of the Hasta category to cast Tidal Wave.", color: "red"}
execute if score @s weapons.channel matches 1.. if score @s weapons.casting matches 60 run return run function weapons:ability/channel/key
execute unless score @s weapons.ultimate.hasta matches 3 run return run title @s actionbar {text: "Tidal Wave is not the ultimate in use: choose it with G.", color: "red"}
execute unless score @s weapons.super matches 100000.. unless entity @s[gamemode=creative] run return run title @s actionbar {text: "Your super is not full: Tidal Wave has to wait.", color: "red"}
scoreboard players set #cast_real weapons.calc 1
scoreboard players set #ability weapons.calc 60
return run function weapons:ability/cast
