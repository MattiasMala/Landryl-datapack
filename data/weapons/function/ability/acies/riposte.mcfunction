execute unless score @s weapons.node.acies.riposte matches 1.. run return run title @s actionbar {text: "Riposte is not unlocked in your Acies skill tree.", color: "red"}
execute unless score @s weapons.attack matches 3 run return run title @s actionbar {text: "Hold a weapon of the Acies category to cast Riposte.", color: "red"}
execute if score @s weapons.channel matches 1.. if score @s weapons.casting matches 5 run return run function weapons:ability/channel/key
execute if score @s weapons.cd.acies.riposte matches 1.. unless entity @s[gamemode=creative] run return run title @s actionbar {text: "Riposte is not ready yet.", color: "red"}
scoreboard players set #cast_real weapons.calc 1
scoreboard players set #ability weapons.calc 5
return run function weapons:ability/cast
