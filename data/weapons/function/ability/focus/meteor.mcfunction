execute unless score @s weapons.node.focus.meteor matches 1.. run return run title @s actionbar {text: "Meteor is not unlocked in your Focus skill tree.", color: "red"}
execute unless score @s weapons.attack matches 1 run return run title @s actionbar {text: "Hold a weapon of the Focus category to cast Meteor.", color: "red"}
execute if score @s weapons.channel matches 1.. if score @s weapons.casting matches 22 run return run function weapons:ability/channel/key
execute unless score @s weapons.ultimate.focus matches 1 run return run title @s actionbar {text: "Meteor is not the ultimate in use: choose it with G.", color: "red"}
execute unless score @s weapons.super matches 100000.. unless entity @s[gamemode=creative] run return run title @s actionbar {text: "Your super is not full: Meteor has to wait.", color: "red"}
scoreboard players set #cast_real weapons.calc 1
scoreboard players set #ability weapons.calc 22
return run function weapons:ability/cast
