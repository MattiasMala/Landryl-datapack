execute unless score @s weapons.node.hasta.whirlpool matches 1.. run return run title @s actionbar {text: "Whirlpool is not unlocked in your Hasta skill tree.", color: "red"}
execute unless score @s weapons.attack matches 6 run return run title @s actionbar {text: "Hold a weapon of the Hasta category to cast Whirlpool.", color: "red"}
execute if score @s weapons.channel matches 1.. if score @s weapons.casting matches 56 run return run function weapons:ability/channel/key
execute if score @s weapons.cd.hasta.whirlpool matches 1.. unless entity @s[gamemode=creative] run return run title @s actionbar {text: "Whirlpool is not ready yet.", color: "red"}
scoreboard players set #mana_need weapons.calc 0
execute unless entity @s[gamemode=creative] run function weapons:ability/mana/need/56
execute if score #mana_need weapons.calc matches 1 run return run title @s actionbar {text: "Not enough mana for Whirlpool.", color: "red"}
execute if score #mana_need weapons.calc matches 2 run return run title @s actionbar {text: "Not enough health for Whirlpool.", color: "red"}
scoreboard players set #cast_real weapons.calc 1
scoreboard players set #ability weapons.calc 56
return run function weapons:ability/cast
