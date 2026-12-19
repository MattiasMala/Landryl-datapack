execute unless score @s weapons.node.telum.blast_rain matches 1.. run return run title @s actionbar {text: "Blast Rain is not unlocked in your Telum skill tree.", color: "red"}
execute unless score @s weapons.attack matches 2 run return run title @s actionbar {text: "Hold a weapon of the Telum category to cast Blast Rain.", color: "red"}
execute if score @s weapons.channel matches 1.. if score @s weapons.casting matches 72 run return run function weapons:ability/channel/key
execute unless score @s weapons.ultimate.telum matches 3 run return run title @s actionbar {text: "Blast Rain is not the ultimate in use: choose it with G.", color: "red"}
execute unless score @s weapons.super matches 100000.. unless entity @s[gamemode=creative] run return run title @s actionbar {text: "Your super is not full: Blast Rain has to wait.", color: "red"}
scoreboard players set #cast_real weapons.calc 1
scoreboard players set #ability weapons.calc 72
return run function weapons:ability/cast
