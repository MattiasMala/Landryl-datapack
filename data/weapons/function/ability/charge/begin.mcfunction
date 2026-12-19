execute if entity @s[gamemode=spectator] run return 0
execute unless score @s weapons.super matches 100000.. unless entity @s[gamemode=creative] run return 0
execute if score @s weapons.channel matches 1.. run return 0
execute if score @s weapons.attack matches 1 if score @s weapons.ultimate.focus matches 1 if score @s weapons.node.focus.meteor matches 1.. run return run function weapons:ability/charge/start/fire
execute if score @s weapons.attack matches 1 if score @s weapons.ultimate.focus matches 2 if score @s weapons.node.focus.arcane_surge matches 1.. run return run function weapons:ability/charge/start/arcane
execute if score @s weapons.attack matches 1 if score @s weapons.ultimate.focus matches 3 if score @s weapons.node.focus.divine_hymn matches 1.. run return run function weapons:ability/charge/start/gold
execute if score @s weapons.attack matches 2 if score @s weapons.ultimate.telum matches 1 if score @s weapons.node.telum.snipe matches 1.. run return run function weapons:ability/charge/start/gold
execute if score @s weapons.attack matches 2 if score @s weapons.ultimate.telum matches 2 if score @s weapons.node.telum.stampede matches 1.. run return run function weapons:ability/charge/start/nature
execute if score @s weapons.attack matches 2 if score @s weapons.ultimate.telum matches 3 if score @s weapons.node.telum.blast_rain matches 1.. run return run function weapons:ability/charge/start/fire
execute if score @s weapons.attack matches 3 if score @s weapons.ultimate.acies matches 1 if score @s weapons.node.acies.death_sentence matches 1.. run return run function weapons:ability/charge/start/blood
execute if score @s weapons.attack matches 3 if score @s weapons.ultimate.acies matches 2 if score @s weapons.node.acies.killing_spree matches 1.. run return run function weapons:ability/charge/start/gold
execute if score @s weapons.attack matches 3 if score @s weapons.ultimate.acies matches 3 if score @s weapons.node.acies.nightfall matches 1.. run return run function weapons:ability/charge/start/shadow
execute if score @s weapons.attack matches 4 if score @s weapons.ultimate.gladius matches 1 if score @s weapons.node.gladius.bladestorm matches 1.. run return run function weapons:ability/charge/start/fire
execute if score @s weapons.attack matches 4 if score @s weapons.ultimate.gladius matches 2 if score @s weapons.node.gladius.avenging_wrath matches 1.. run return run function weapons:ability/charge/start/gold
execute if score @s weapons.attack matches 4 if score @s weapons.ultimate.gladius matches 3 if score @s weapons.node.gladius.hundred_cuts matches 1.. run return run function weapons:ability/charge/start/wind
execute if score @s weapons.attack matches 5 if score @s weapons.ultimate.gravis matches 1 if score @s weapons.node.gravis.berserk matches 1.. run return run function weapons:ability/charge/start/blood
execute if score @s weapons.attack matches 5 if score @s weapons.ultimate.gravis matches 2 if score @s weapons.node.gravis.unbreakable matches 1.. run return run function weapons:ability/charge/start/frost
execute if score @s weapons.attack matches 5 if score @s weapons.ultimate.gravis matches 3 if score @s weapons.node.gravis.cataclysm matches 1.. run return run function weapons:ability/charge/start/earth
execute if score @s weapons.attack matches 6 if score @s weapons.ultimate.hasta matches 1 if score @s weapons.node.hasta.skewer matches 1.. run return run function weapons:ability/charge/start/nature
execute if score @s weapons.attack matches 6 if score @s weapons.ultimate.hasta matches 2 if score @s weapons.node.hasta.army_of_the_dead matches 1.. run return run function weapons:ability/charge/start/shadow
execute if score @s weapons.attack matches 6 if score @s weapons.ultimate.hasta matches 3 if score @s weapons.node.hasta.tidal_wave matches 1.. run return run function weapons:ability/charge/start/water
