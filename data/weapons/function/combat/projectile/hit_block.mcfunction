execute if score @s weapons.p.clear matches 1 if score @s weapons.p.arrow matches 1 if block ~ ~ ~ #weapons:clear_line run return run function weapons:node/telum/clear_line/through
execute if score @s weapons.p.phase matches 1.. if function weapons:combat/projectile/phase run return 0
execute if function weapons:node/acies/ricochet/deflect run return 0
execute if entity @s[tag=weapons.node.refraction] if function weapons:node/focus/refraction/deflect run return 0
execute if score @s weapons.p.burst matches 1.. positioned ^ ^ ^-0.5 run return run function weapons:combat/projectile/impact
scoreboard players set #landed weapons.calc 2
execute if score @s weapons.p.event matches 1.. positioned ^ ^ ^-0.5 run function weapons:combat/projectile/stopped
particle minecraft:smoke ~ ~ ~ 0.1 0.1 0.1 0.02 4
kill @s
return 1
