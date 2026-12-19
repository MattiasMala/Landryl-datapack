scoreboard players add @s weapons.p.steps 1
execute if score @s weapons.p.trail matches 1.. if score @s weapons.p.steps matches ..16 run function weapons:combat/projectile/trail
execute if score @s weapons.p.trail matches 1.. if score @s weapons.p.steps matches 17.. run particle minecraft:end_rod ~ ~ ~ 0 0 0 0 1 force
execute unless score @s weapons.p.trail matches 1.. unless entity @s[tag=weapons.thrown] unless entity @s[type=minecraft:item_display] run particle minecraft:end_rod ~ ~ ~ 0 0 0 0 1 force
execute unless score @s weapons.p.wide matches 1.. positioned ~-0.5 ~-0.5 ~-0.5 as @e[dx=0, dy=0, dz=0, type=!#weapons:not_target, tag=!weapons.projectile, tag=!weapons.thing, tag=!weapons.companion] unless score @s weapons.pid = #owner weapons.calc unless entity @s[type=player, gamemode=spectator] run tag @s add weapons.target
execute if score @s weapons.p.wide matches 1.. positioned ~-1.5 ~-1 ~-1.5 as @e[dx=2, dy=1, dz=2, type=!#weapons:not_target, tag=!weapons.projectile, tag=!weapons.thing, tag=!weapons.companion] unless score @s weapons.pid = #owner weapons.calc unless entity @s[type=player, gamemode=spectator] run tag @s add weapons.target
execute if score @s weapons.p.mend matches 1.. run function weapons:combat/projectile/mend
execute if score @s weapons.p.pierce matches 1.. run return run function weapons:combat/projectile/pierce
execute if entity @e[tag=weapons.target] run return run function weapons:combat/projectile/impact
execute if entity @s[tag=weapons.node.refraction] if block ~ ~ ~ minecraft:water if function weapons:node/focus/refraction/deflect run return 0
execute unless block ~ ~ ~ #weapons:passable run return run function weapons:combat/projectile/hit_block
return 0
