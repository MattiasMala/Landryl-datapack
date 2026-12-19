execute unless score @s weapons.node.gladius.divine_storm matches 1.. run return run title @s actionbar {text: "Divine Storm is not unlocked in your Gladius skill tree.", color: "red"}
execute unless score @s weapons.attack matches 4 run return run title @s actionbar {text: "Hold a weapon of the Gladius category to cast Divine Storm.", color: "red"}
execute if score @s weapons.channel matches 1.. if score @s weapons.casting matches 30 run return run function weapons:ability/channel/key
execute if score @s weapons.cd.gladius.divine_storm matches 1.. unless entity @s[gamemode=creative] run return run title @s actionbar {text: "Divine Storm is not ready yet.", color: "red"}
scoreboard players set #mana_need weapons.calc 0
execute unless entity @s[gamemode=creative] run function weapons:ability/mana/need/30
execute if score #mana_need weapons.calc matches 1 run return run title @s actionbar {text: "Not enough mana for Divine Storm.", color: "red"}
execute if score #mana_need weapons.calc matches 2 run return run title @s actionbar {text: "Not enough health for Divine Storm.", color: "red"}
scoreboard players set #cast_real weapons.calc 1
scoreboard players set #ability weapons.calc 30
return run function weapons:ability/cast
