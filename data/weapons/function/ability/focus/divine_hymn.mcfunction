execute unless score @s weapons.node.focus.divine_hymn matches 1.. run return run title @s actionbar {text: "Divine Hymn is not unlocked in your Focus skill tree.", color: "red"}
execute unless score @s weapons.attack matches 1 run return run title @s actionbar {text: "Hold a weapon of the Focus category to cast Divine Hymn.", color: "red"}
execute if score @s weapons.channel matches 1.. if score @s weapons.casting matches 24 run return run function weapons:ability/channel/key
execute unless score @s weapons.ultimate.focus matches 3 run return run title @s actionbar {text: "Divine Hymn is not the ultimate in use: choose it with G.", color: "red"}
execute unless score @s weapons.super matches 100000.. unless entity @s[gamemode=creative] run return run title @s actionbar {text: "Your super is not full: Divine Hymn has to wait.", color: "red"}
scoreboard players set #cast_real weapons.calc 1
scoreboard players set #ability weapons.calc 24
return run function weapons:ability/cast
