execute unless score @s weapons.node.gravis.fissure matches 1.. run return run title @s actionbar {text: "Fissure is not unlocked in your Gravis skill tree.", color: "red"}
execute unless score @s weapons.attack matches 5 run return run title @s actionbar {text: "Hold a weapon of the Gravis category to cast Fissure.", color: "red"}
execute if score @s weapons.channel matches 1.. if score @s weapons.casting matches 43 run return run function weapons:ability/channel/key
execute if score @s weapons.cd.gravis.fissure matches 1.. unless entity @s[gamemode=creative] run return run title @s actionbar {text: "Fissure is not ready yet.", color: "red"}
scoreboard players set #cast_real weapons.calc 1
scoreboard players set #ability weapons.calc 43
return run function weapons:ability/cast
