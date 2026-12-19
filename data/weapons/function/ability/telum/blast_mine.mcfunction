execute unless score @s weapons.node.telum.blast_mine matches 1.. run return run title @s actionbar {text: "Blast Mine is not unlocked in your Telum skill tree.", color: "red"}
execute unless score @s weapons.attack matches 2 run return run title @s actionbar {text: "Hold a weapon of the Telum category to cast Blast Mine.", color: "red"}
execute if score @s weapons.channel matches 1.. if score @s weapons.casting matches 69 run return run function weapons:ability/channel/key
execute if score @s weapons.cd.telum.blast_mine matches 1.. unless entity @s[gamemode=creative] run return run title @s actionbar {text: "Blast Mine is not ready yet.", color: "red"}
scoreboard players set #cast_real weapons.calc 1
scoreboard players set #ability weapons.calc 69
return run function weapons:ability/cast
