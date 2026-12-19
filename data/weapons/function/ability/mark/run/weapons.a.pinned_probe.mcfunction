function weapons:node/acies/pinned/probe
scoreboard players remove @s weapons.a.pinned_probe 1
execute if score @s weapons.a.pinned_probe matches 1.. run scoreboard players set #marked weapons.calc 1
