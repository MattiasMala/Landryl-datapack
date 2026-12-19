execute unless score @s weapons.attack matches 2 run return run title @s actionbar {text: "Hold a weapon of the Telum category to cast Sniper's Mark.", color: "red"}
execute if score @s weapons.channel matches 1.. if score @s weapons.casting matches 62 run return run function weapons:ability/channel/key
scoreboard players set #cast_real weapons.calc 0
scoreboard players set #ability weapons.calc 62
return run function weapons:ability/cast
