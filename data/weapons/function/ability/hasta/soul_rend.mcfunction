execute unless score @s weapons.node.hasta.soul_rend matches 1.. run return run title @s actionbar {text: "Soul Rend is not unlocked in your Hasta skill tree.", color: "red"}
execute unless score @s weapons.attack matches 6 run return run title @s actionbar {text: "Hold a weapon of the Hasta category to cast Soul Rend.", color: "red"}
execute if score @s weapons.channel matches 1.. if score @s weapons.casting matches 54 run return run function weapons:ability/channel/key
execute if score @s weapons.cd.hasta.soul_rend matches 1.. unless entity @s[gamemode=creative] run return run title @s actionbar {text: "Soul Rend is not ready yet.", color: "red"}
scoreboard players set #mana_need weapons.calc 0
execute unless entity @s[gamemode=creative] run function weapons:ability/mana/need/54
execute if score #mana_need weapons.calc matches 1 run return run title @s actionbar {text: "Not enough mana for Soul Rend.", color: "red"}
execute if score #mana_need weapons.calc matches 2 run return run title @s actionbar {text: "Not enough health for Soul Rend.", color: "red"}
scoreboard players set #cast_real weapons.calc 1
scoreboard players set #ability weapons.calc 54
return run function weapons:ability/cast
