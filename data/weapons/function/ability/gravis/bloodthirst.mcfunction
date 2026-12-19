execute unless score @s weapons.node.gravis.bloodthirst matches 1.. run return run title @s actionbar {text: "Bloodthirst is not unlocked in your Gravis skill tree.", color: "red"}
execute unless score @s weapons.attack matches 5 run return run title @s actionbar {text: "Hold a weapon of the Gravis category to cast Bloodthirst.", color: "red"}
execute if score @s weapons.channel matches 1.. if score @s weapons.casting matches 38 run return run function weapons:ability/channel/key
execute if score @s weapons.cd.gravis.bloodthirst matches 1.. unless entity @s[gamemode=creative] run return run title @s actionbar {text: "Bloodthirst is not ready yet.", color: "red"}
scoreboard players set #cast_real weapons.calc 1
scoreboard players set #ability weapons.calc 38
return run function weapons:ability/cast
