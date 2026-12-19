execute unless score @s weapons.node.focus.sanctuary matches 1.. run return run title @s actionbar {text: "Sanctuary is not unlocked in your Focus skill tree.", color: "red"}
execute unless score @s weapons.attack matches 1 run return run title @s actionbar {text: "Hold a weapon of the Focus category to cast Sanctuary.", color: "red"}
execute if score @s weapons.channel matches 1.. if score @s weapons.casting matches 20 run return run function weapons:ability/channel/key
execute if score @s weapons.cd.focus.sanctuary matches 1.. unless entity @s[gamemode=creative] run return run title @s actionbar {text: "Sanctuary is not ready yet.", color: "red"}
scoreboard players set #mana_need weapons.calc 0
execute unless entity @s[gamemode=creative] run function weapons:ability/mana/need/20
execute if score #mana_need weapons.calc matches 1 run return run title @s actionbar {text: "Not enough mana for Sanctuary.", color: "red"}
execute if score #mana_need weapons.calc matches 2 run return run title @s actionbar {text: "Not enough health for Sanctuary.", color: "red"}
scoreboard players set #cast_real weapons.calc 1
scoreboard players set #ability weapons.calc 20
return run function weapons:ability/cast
