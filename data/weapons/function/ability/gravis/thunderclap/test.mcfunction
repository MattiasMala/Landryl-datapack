execute unless score @s weapons.attack matches 5 run return run title @s actionbar {text: "Hold a weapon of the Gravis category to cast Thunderclap.", color: "red"}
execute if score @s weapons.channel matches 1.. if score @s weapons.casting matches 45 run return run function weapons:ability/channel/key
scoreboard players set #cast_real weapons.calc 0
scoreboard players set #ability weapons.calc 45
return run function weapons:ability/cast
