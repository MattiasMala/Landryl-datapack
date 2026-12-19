execute unless score @s weapons.node.acies.shadowstep matches 1.. run return run title @s actionbar {text: "Shadowstep is not unlocked in your Acies skill tree.", color: "red"}
execute unless score @s weapons.attack matches 3 run return run title @s actionbar {text: "Hold a weapon of the Acies category to cast Shadowstep.", color: "red"}
execute if score @s weapons.channel matches 1.. if score @s weapons.casting matches 7 run return run function weapons:ability/channel/key
execute if score @s weapons.cd.acies.shadowstep matches 1.. unless entity @s[gamemode=creative] run return run title @s actionbar {text: "Shadowstep is not ready yet.", color: "red"}
scoreboard players set #mana_need weapons.calc 0
execute unless entity @s[gamemode=creative] run function weapons:ability/mana/need/7
execute if score #mana_need weapons.calc matches 1 run return run title @s actionbar {text: "Not enough mana for Shadowstep.", color: "red"}
execute if score #mana_need weapons.calc matches 2 run return run title @s actionbar {text: "Not enough health for Shadowstep.", color: "red"}
scoreboard players set #cast_real weapons.calc 1
scoreboard players set #ability weapons.calc 7
return run function weapons:ability/cast
