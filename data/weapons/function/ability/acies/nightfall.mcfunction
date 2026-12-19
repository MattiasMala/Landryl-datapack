execute unless score @s weapons.node.acies.nightfall matches 1.. run return run title @s actionbar {text: "Nightfall is not unlocked in your Acies skill tree.", color: "red"}
execute unless score @s weapons.attack matches 3 run return run title @s actionbar {text: "Hold a weapon of the Acies category to cast Nightfall.", color: "red"}
execute if score @s weapons.channel matches 1.. if score @s weapons.casting matches 12 run return run function weapons:ability/channel/key
execute unless score @s weapons.ultimate.acies matches 3 run return run title @s actionbar {text: "Nightfall is not the ultimate in use: choose it with G.", color: "red"}
execute unless score @s weapons.super matches 100000.. unless entity @s[gamemode=creative] run return run title @s actionbar {text: "Your super is not full: Nightfall has to wait.", color: "red"}
scoreboard players set #cast_real weapons.calc 1
scoreboard players set #ability weapons.calc 12
return run function weapons:ability/cast
