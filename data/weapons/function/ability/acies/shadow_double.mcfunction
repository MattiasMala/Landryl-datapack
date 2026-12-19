execute unless score @s weapons.node.acies.shadow_double matches 1.. run return run title @s actionbar {text: "Shadow Double is not unlocked in your Acies skill tree.", color: "red"}
execute unless score @s weapons.attack matches 3 run return run title @s actionbar {text: "Hold a weapon of the Acies category to cast Shadow Double.", color: "red"}
execute if score @s weapons.channel matches 1.. if score @s weapons.casting matches 8 run return run function weapons:ability/channel/key
execute if score @s weapons.cd.acies.shadow_double matches 1.. unless entity @s[gamemode=creative] run return run title @s actionbar {text: "Shadow Double is not ready yet.", color: "red"}
scoreboard players set #mana_need weapons.calc 0
execute unless entity @s[gamemode=creative] run function weapons:ability/mana/need/8
execute if score #mana_need weapons.calc matches 1 run return run title @s actionbar {text: "Not enough mana for Shadow Double.", color: "red"}
execute if score #mana_need weapons.calc matches 2 run return run title @s actionbar {text: "Not enough health for Shadow Double.", color: "red"}
scoreboard players set #cast_real weapons.calc 1
scoreboard players set #ability weapons.calc 8
return run function weapons:ability/cast
