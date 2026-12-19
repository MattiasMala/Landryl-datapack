execute unless score @s weapons.node.focus.arcane_surge matches 1.. run return run title @s actionbar {text: "Arcane Surge is not unlocked in your Focus skill tree.", color: "red"}
execute unless score @s weapons.attack matches 1 run return run title @s actionbar {text: "Hold a weapon of the Focus category to cast Arcane Surge.", color: "red"}
execute if score @s weapons.channel matches 1.. if score @s weapons.casting matches 23 run return run function weapons:ability/channel/key
execute unless score @s weapons.ultimate.focus matches 2 run return run title @s actionbar {text: "Arcane Surge is not the ultimate in use: choose it with G.", color: "red"}
execute unless score @s weapons.super matches 100000.. unless entity @s[gamemode=creative] run return run title @s actionbar {text: "Your super is not full: Arcane Surge has to wait.", color: "red"}
scoreboard players set #cast_real weapons.calc 1
scoreboard players set #ability weapons.calc 23
return run function weapons:ability/cast
