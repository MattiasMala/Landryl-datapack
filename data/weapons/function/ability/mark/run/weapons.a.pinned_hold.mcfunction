function weapons:node/acies/pinned/held
scoreboard players remove @s weapons.a.pinned_hold 1
execute if score @s weapons.a.pinned_hold matches 1.. run scoreboard players set #marked weapons.calc 1
