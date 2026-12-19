execute unless score @s weapons.node.gravis.berserk matches 1.. run return run title @s actionbar {text: "Berserk is not unlocked in your Gravis skill tree.", color: "red"}
execute unless score @s weapons.attack matches 5 run return run title @s actionbar {text: "Hold a weapon of the Gravis category to cast Berserk.", color: "red"}
execute if score @s weapons.channel matches 1.. if score @s weapons.casting matches 46 run return run function weapons:ability/channel/key
execute unless score @s weapons.ultimate.gravis matches 1 run return run title @s actionbar {text: "Berserk is not the ultimate in use: choose it with G.", color: "red"}
execute unless score @s weapons.super matches 100000.. unless entity @s[gamemode=creative] run return run title @s actionbar {text: "Your super is not full: Berserk has to wait.", color: "red"}
scoreboard players set #cast_real weapons.calc 1
scoreboard players set #ability weapons.calc 46
return run function weapons:ability/cast
