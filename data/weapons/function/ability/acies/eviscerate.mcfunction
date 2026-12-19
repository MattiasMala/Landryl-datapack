execute unless score @s weapons.node.acies.eviscerate matches 1.. run return run title @s actionbar {text: "Eviscerate is not unlocked in your Acies skill tree.", color: "red"}
execute unless score @s weapons.attack matches 3 run return run title @s actionbar {text: "Hold a weapon of the Acies category to cast Eviscerate.", color: "red"}
execute if score @s weapons.channel matches 1.. if score @s weapons.casting matches 3 run return run function weapons:ability/channel/key
execute if score @s weapons.cd.acies.eviscerate matches 1.. unless entity @s[gamemode=creative] run return run title @s actionbar {text: "Eviscerate is not ready yet.", color: "red"}
scoreboard players set #cast_real weapons.calc 1
scoreboard players set #ability weapons.calc 3
return run function weapons:ability/cast
