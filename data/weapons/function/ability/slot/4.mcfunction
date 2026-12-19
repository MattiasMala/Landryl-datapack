scoreboard players set #key weapons.calc 4
execute if score @s weapons.attack matches 1 if score @s weapons.ultimate.focus matches 1 run return run function weapons:ability/focus/meteor
execute if score @s weapons.attack matches 1 if score @s weapons.ultimate.focus matches 2 run return run function weapons:ability/focus/arcane_surge
execute if score @s weapons.attack matches 1 if score @s weapons.ultimate.focus matches 3 run return run function weapons:ability/focus/divine_hymn
execute if score @s weapons.attack matches 2 if score @s weapons.ultimate.telum matches 1 run return run function weapons:ability/telum/snipe
execute if score @s weapons.attack matches 2 if score @s weapons.ultimate.telum matches 2 run return run function weapons:ability/telum/stampede
execute if score @s weapons.attack matches 2 if score @s weapons.ultimate.telum matches 3 run return run function weapons:ability/telum/blast_rain
execute if score @s weapons.attack matches 3 if score @s weapons.ultimate.acies matches 1 run return run function weapons:ability/acies/death_sentence
execute if score @s weapons.attack matches 3 if score @s weapons.ultimate.acies matches 2 run return run function weapons:ability/acies/killing_spree
execute if score @s weapons.attack matches 3 if score @s weapons.ultimate.acies matches 3 run return run function weapons:ability/acies/nightfall
execute if score @s weapons.attack matches 4 if score @s weapons.ultimate.gladius matches 1 run return run function weapons:ability/gladius/bladestorm
execute if score @s weapons.attack matches 4 if score @s weapons.ultimate.gladius matches 2 run return run function weapons:ability/gladius/avenging_wrath
execute if score @s weapons.attack matches 4 if score @s weapons.ultimate.gladius matches 3 run return run function weapons:ability/gladius/hundred_cuts
execute if score @s weapons.attack matches 5 if score @s weapons.ultimate.gravis matches 1 run return run function weapons:ability/gravis/berserk
execute if score @s weapons.attack matches 5 if score @s weapons.ultimate.gravis matches 2 run return run function weapons:ability/gravis/unbreakable
execute if score @s weapons.attack matches 5 if score @s weapons.ultimate.gravis matches 3 run return run function weapons:ability/gravis/cataclysm
execute if score @s weapons.attack matches 6 if score @s weapons.ultimate.hasta matches 1 run return run function weapons:ability/hasta/skewer
execute if score @s weapons.attack matches 6 if score @s weapons.ultimate.hasta matches 2 run return run function weapons:ability/hasta/army_of_the_dead
execute if score @s weapons.attack matches 6 if score @s weapons.ultimate.hasta matches 3 run return run function weapons:ability/hasta/tidal_wave
title @s actionbar {text: "No ultimate in use: press G to choose one.", color: "gray"}
