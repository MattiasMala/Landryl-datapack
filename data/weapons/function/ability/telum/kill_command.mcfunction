execute unless score @s weapons.node.telum.kill_command matches 1.. run return run title @s actionbar {text: "Kill Command is not unlocked in your Telum skill tree.", color: "red"}
execute unless score @s weapons.attack matches 2 run return run title @s actionbar {text: "Hold a weapon of the Telum category to cast Kill Command.", color: "red"}
execute if score @s weapons.channel matches 1.. if score @s weapons.casting matches 66 run return run function weapons:ability/channel/key
execute if score @s weapons.cd.telum.kill_command matches 1.. unless entity @s[gamemode=creative] run return run title @s actionbar {text: "Kill Command is not ready yet.", color: "red"}
scoreboard players set #cast_real weapons.calc 1
scoreboard players set #ability weapons.calc 66
return run function weapons:ability/cast
