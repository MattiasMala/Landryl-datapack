execute unless score @s weapons.node.gladius.wind_slash matches 1.. run return run title @s actionbar {text: "Wind Slash is not unlocked in your Gladius skill tree.", color: "red"}
execute unless score @s weapons.attack matches 4 run return run title @s actionbar {text: "Hold a weapon of the Gladius category to cast Wind Slash.", color: "red"}
execute if score @s weapons.channel matches 1.. if score @s weapons.casting matches 31 run return run function weapons:ability/channel/key
execute if score @s weapons.cd.gladius.wind_slash matches 1.. unless entity @s[gamemode=creative] run return run title @s actionbar {text: "Wind Slash is not ready yet.", color: "red"}
scoreboard players set #mana_need weapons.calc 0
execute unless entity @s[gamemode=creative] run function weapons:ability/mana/need/31
execute if score #mana_need weapons.calc matches 1 run return run title @s actionbar {text: "Not enough mana for Wind Slash.", color: "red"}
execute if score #mana_need weapons.calc matches 2 run return run title @s actionbar {text: "Not enough health for Wind Slash.", color: "red"}
scoreboard players set #cast_real weapons.calc 1
scoreboard players set #ability weapons.calc 31
return run function weapons:ability/cast
