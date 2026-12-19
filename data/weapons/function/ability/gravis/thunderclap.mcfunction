execute unless score @s weapons.node.gravis.thunderclap matches 1.. run return run title @s actionbar {text: "Thunderclap is not unlocked in your Gravis skill tree.", color: "red"}
execute unless score @s weapons.attack matches 5 run return run title @s actionbar {text: "Hold a weapon of the Gravis category to cast Thunderclap.", color: "red"}
execute if score @s weapons.channel matches 1.. if score @s weapons.casting matches 45 run return run function weapons:ability/channel/key
execute if score @s weapons.cd.gravis.thunderclap matches 1.. unless entity @s[gamemode=creative] run return run title @s actionbar {text: "Thunderclap is not ready yet.", color: "red"}
scoreboard players set #mana_need weapons.calc 0
execute unless entity @s[gamemode=creative] run function weapons:ability/mana/need/45
execute if score #mana_need weapons.calc matches 1 run return run title @s actionbar {text: "Not enough mana for Thunderclap.", color: "red"}
execute if score #mana_need weapons.calc matches 2 run return run title @s actionbar {text: "Not enough health for Thunderclap.", color: "red"}
scoreboard players set #cast_real weapons.calc 1
scoreboard players set #ability weapons.calc 45
return run function weapons:ability/cast
