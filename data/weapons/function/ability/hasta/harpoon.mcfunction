execute unless score @s weapons.node.hasta.harpoon matches 1.. run return run title @s actionbar {text: "Harpoon is not unlocked in your Hasta skill tree.", color: "red"}
execute unless score @s weapons.attack matches 6 run return run title @s actionbar {text: "Hold a weapon of the Hasta category to cast Harpoon.", color: "red"}
execute if score @s weapons.channel matches 1.. if score @s weapons.casting matches 49 run return run function weapons:ability/channel/key
execute if score @s weapons.cd.hasta.harpoon matches 1.. unless entity @s[gamemode=creative] run return run title @s actionbar {text: "Harpoon is not ready yet.", color: "red"}
scoreboard players set #cast_real weapons.calc 1
scoreboard players set #ability weapons.calc 49
return run function weapons:ability/cast
