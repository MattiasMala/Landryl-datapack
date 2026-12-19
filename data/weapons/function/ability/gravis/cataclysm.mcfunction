execute unless score @s weapons.node.gravis.cataclysm matches 1.. run return run title @s actionbar {text: "Cataclysm is not unlocked in your Gravis skill tree.", color: "red"}
execute unless score @s weapons.attack matches 5 run return run title @s actionbar {text: "Hold a weapon of the Gravis category to cast Cataclysm.", color: "red"}
execute if score @s weapons.channel matches 1.. if score @s weapons.casting matches 48 run return run function weapons:ability/channel/key
execute unless score @s weapons.ultimate.gravis matches 3 run return run title @s actionbar {text: "Cataclysm is not the ultimate in use: choose it with G.", color: "red"}
execute unless score @s weapons.super matches 100000.. unless entity @s[gamemode=creative] run return run title @s actionbar {text: "Your super is not full: Cataclysm has to wait.", color: "red"}
scoreboard players set #cast_real weapons.calc 1
scoreboard players set #ability weapons.calc 48
return run function weapons:ability/cast
