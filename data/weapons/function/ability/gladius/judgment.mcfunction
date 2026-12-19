execute unless score @s weapons.node.gladius.judgment matches 1.. run return run title @s actionbar {text: "Judgment is not unlocked in your Gladius skill tree.", color: "red"}
execute unless score @s weapons.attack matches 4 run return run title @s actionbar {text: "Hold a weapon of the Gladius category to cast Judgment.", color: "red"}
execute if score @s weapons.channel matches 1.. if score @s weapons.casting matches 28 run return run function weapons:ability/channel/key
execute if score @s weapons.cd.gladius.judgment matches 1.. unless entity @s[gamemode=creative] run return run title @s actionbar {text: "Judgment is not ready yet.", color: "red"}
scoreboard players set #mana_need weapons.calc 0
execute unless entity @s[gamemode=creative] run function weapons:ability/mana/need/28
execute if score #mana_need weapons.calc matches 1 run return run title @s actionbar {text: "Not enough mana for Judgment.", color: "red"}
execute if score #mana_need weapons.calc matches 2 run return run title @s actionbar {text: "Not enough health for Judgment.", color: "red"}
scoreboard players set #cast_real weapons.calc 1
scoreboard players set #ability weapons.calc 28
return run function weapons:ability/cast
