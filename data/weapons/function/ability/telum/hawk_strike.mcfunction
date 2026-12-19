execute unless score @s weapons.node.telum.hawk_strike matches 1.. run return run title @s actionbar {text: "Hawk Strike is not unlocked in your Telum skill tree.", color: "red"}
execute unless score @s weapons.attack matches 2 run return run title @s actionbar {text: "Hold a weapon of the Telum category to cast Hawk Strike.", color: "red"}
execute if score @s weapons.channel matches 1.. if score @s weapons.casting matches 65 run return run function weapons:ability/channel/key
execute if score @s weapons.cd.telum.hawk_strike matches 1.. unless entity @s[gamemode=creative] run return run title @s actionbar {text: "Hawk Strike is not ready yet.", color: "red"}
scoreboard players set #cast_real weapons.calc 1
scoreboard players set #ability weapons.calc 65
return run function weapons:ability/cast
