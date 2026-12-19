execute unless score @s weapons.attack matches 4 run return run title @s actionbar {text: "Hold a weapon of the Gladius category to cast Mortal Strike.", color: "red"}
execute if score @s weapons.channel matches 1.. if score @s weapons.casting matches 25 run return run function weapons:ability/channel/key
scoreboard players set #cast_real weapons.calc 0
scoreboard players set #ability weapons.calc 25
return run function weapons:ability/cast
