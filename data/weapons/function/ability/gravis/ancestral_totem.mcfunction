execute unless score @s weapons.node.gravis.ancestral_totem matches 1.. run return run title @s actionbar {text: "Ancestral Totem is not unlocked in your Gravis skill tree.", color: "red"}
execute unless score @s weapons.attack matches 5 run return run title @s actionbar {text: "Hold a weapon of the Gravis category to cast Ancestral Totem.", color: "red"}
execute if score @s weapons.channel matches 1.. if score @s weapons.casting matches 44 run return run function weapons:ability/channel/key
execute if score @s weapons.cd.gravis.ancestral_totem matches 1.. unless entity @s[gamemode=creative] run return run title @s actionbar {text: "Ancestral Totem is not ready yet.", color: "red"}
scoreboard players set #mana_need weapons.calc 0
execute unless entity @s[gamemode=creative] run function weapons:ability/mana/need/44
execute if score #mana_need weapons.calc matches 1 run return run title @s actionbar {text: "Not enough mana for Ancestral Totem.", color: "red"}
execute if score #mana_need weapons.calc matches 2 run return run title @s actionbar {text: "Not enough health for Ancestral Totem.", color: "red"}
scoreboard players set #cast_real weapons.calc 1
scoreboard players set #ability weapons.calc 44
return run function weapons:ability/cast
