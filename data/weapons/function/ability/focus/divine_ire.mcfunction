execute unless score @s weapons.node.focus.divine_ire matches 1.. run return run title @s actionbar {text: "Divine Ire is not unlocked in your Focus skill tree.", color: "red"}
execute unless score @s weapons.attack matches 1 run return run title @s actionbar {text: "Hold a weapon of the Focus category to cast Divine Ire.", color: "red"}
execute if score @s weapons.channel matches 1.. if score @s weapons.casting matches 21 run return run function weapons:ability/channel/key
execute if score @s weapons.cd.focus.divine_ire matches 1.. unless entity @s[gamemode=creative] run return run title @s actionbar {text: "Divine Ire is not ready yet.", color: "red"}
scoreboard players set #mana_need weapons.calc 0
execute unless entity @s[gamemode=creative] run function weapons:ability/mana/need/21
execute if score #mana_need weapons.calc matches 1 run return run title @s actionbar {text: "Not enough mana for Divine Ire.", color: "red"}
execute if score #mana_need weapons.calc matches 2 run return run title @s actionbar {text: "Not enough health for Divine Ire.", color: "red"}
scoreboard players set #cast_real weapons.calc 1
scoreboard players set #ability weapons.calc 21
return run function weapons:ability/cast
