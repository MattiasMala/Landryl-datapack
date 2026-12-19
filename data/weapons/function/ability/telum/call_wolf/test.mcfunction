execute unless score @s weapons.attack matches 2 run return run title @s actionbar {text: "Hold a weapon of the Telum category to cast Call Wolf.", color: "red"}
execute if score @s weapons.channel matches 1.. if score @s weapons.casting matches 64 run return run function weapons:ability/channel/key
scoreboard players set #cast_real weapons.calc 0
scoreboard players set #ability weapons.calc 64
return run function weapons:ability/cast
