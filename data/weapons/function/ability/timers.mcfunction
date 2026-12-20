function weapons:ability/cooldowns
execute as @a if score @s weapons.a.riposte matches 1.. run scoreboard players remove @s weapons.a.riposte 1
execute as @a if score @s weapons.a.shadowstep matches 1.. run scoreboard players remove @s weapons.a.shadowstep 1
execute as @a if score @s weapons.a.double matches 1.. run scoreboard players remove @s weapons.a.double 1
execute as @a if score @s weapons.a.umbral matches 1.. at @s run function weapons:ability/acies/umbral_blades/turn
execute as @a if score @s weapons.a.umbral matches 1 at @s run function weapons:ability/acies/umbral_blades/over
execute as @a if score @s weapons.a.umbral matches 1.. run scoreboard players remove @s weapons.a.umbral 1
execute as @a if score @s weapons.a.spree matches 1.. at @s run function weapons:ability/acies/killing_spree/each
execute as @a if score @s weapons.a.spree matches 1.. run scoreboard players remove @s weapons.a.spree 1
execute as @a if score @s weapons.a.death_from_above_safe matches 1.. run scoreboard players remove @s weapons.a.death_from_above_safe 1
execute as @a if score @s weapons.a.one_by_one matches 1.. run scoreboard players remove @s weapons.a.one_by_one 1
execute as @a if score @s weapons.a.surge matches 1.. run scoreboard players remove @s weapons.a.surge 1
execute as @a if score @s weapons.a.hallowed matches 1.. run scoreboard players remove @s weapons.a.hallowed 1
execute as @a if score @s weapons.a.redash matches 1.. run scoreboard players remove @s weapons.a.redash 1
execute as @a if score @s weapons.a.wrath matches 1.. run scoreboard players remove @s weapons.a.wrath 1
execute as @a if score @s weapons.a.cuts matches 1.. at @s run function weapons:ability/gladius/hundred_cuts/each
execute as @a if score @s weapons.a.cuts matches 1.. run scoreboard players remove @s weapons.a.cuts 1
execute as @a if score @s weapons.a.wall_kick_sweep matches 1.. run scoreboard players remove @s weapons.a.wall_kick_sweep 1
execute as @a if score @s weapons.a.momentum matches 1.. at @s run function weapons:node/gladius/momentum/each
execute as @a if score @s weapons.a.momentum matches 1.. run scoreboard players remove @s weapons.a.momentum 1
execute as @a if score @s weapons.a.challenge matches 1.. at @s run function weapons:ability/gravis/challenge/held
execute as @a if score @s weapons.a.challenge matches 1.. run scoreboard players remove @s weapons.a.challenge 1
execute as @a if score @s weapons.a.berserk matches 1.. run scoreboard players remove @s weapons.a.berserk 1
execute as @a if score @s weapons.a.unbreakable matches 1 at @s run function weapons:ability/gravis/unbreakable/burst
execute as @a if score @s weapons.a.unbreakable matches 1.. run scoreboard players remove @s weapons.a.unbreakable 1
execute as @a if score @s weapons.a.vaulting matches 1.. at @s run function weapons:node/hasta/vault/flight
execute as @a if score @s weapons.a.vaulting matches 1.. run scoreboard players remove @s weapons.a.vaulting 1
