execute unless score @s weapons.attack matches 1 run return run title @s actionbar {text: "Hold a weapon of the Focus category to cast Meteor.", color: "red"}
execute if score @s weapons.channel matches 1.. if score @s weapons.casting matches 22 run return run function weapons:ability/channel/key
scoreboard players set #cast_real weapons.calc 0
scoreboard players set #ability weapons.calc 22
return run function weapons:ability/cast
