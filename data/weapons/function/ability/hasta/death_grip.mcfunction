execute unless score @s weapons.node.hasta.death_grip matches 1.. run return run title @s actionbar {text: "Death Grip is not unlocked in your Hasta skill tree.", color: "red"}
execute unless score @s weapons.attack matches 6 run return run title @s actionbar {text: "Hold a weapon of the Hasta category to cast Death Grip.", color: "red"}
execute if score @s weapons.channel matches 1.. if score @s weapons.casting matches 53 run return run function weapons:ability/channel/key
execute if score @s weapons.cd.hasta.death_grip matches 1.. unless entity @s[gamemode=creative] run return run title @s actionbar {text: "Death Grip is not ready yet.", color: "red"}
scoreboard players set #mana_need weapons.calc 0
execute unless entity @s[gamemode=creative] run function weapons:ability/mana/need/53
execute if score #mana_need weapons.calc matches 1 run return run title @s actionbar {text: "Not enough mana for Death Grip.", color: "red"}
execute if score #mana_need weapons.calc matches 2 run return run title @s actionbar {text: "Not enough health for Death Grip.", color: "red"}
scoreboard players set #cast_real weapons.calc 1
scoreboard players set #ability weapons.calc 53
return run function weapons:ability/cast
