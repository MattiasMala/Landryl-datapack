# As a projectile at its position, after each step: hits the entities in the block around it
# (never its owner, #owner; a wide one, weapons.p.wide, in a box 3 blocks across) or stops on a
# solid block. Returns 1 when it is gone. One that pierces (weapons.p.pierce) hits and flies on.
# Its trail is a particle where it is. On its first steps the trail of a shot comes from the
# weapon instead (weapons.p.trail: weapons:combat/projectile/trail, landryl/moves.py trail), and
# joins the projectile after TRAIL_JOIN blocks. A thrown weapon (weapons.thrown) and a
# projectile that is an item display leave no trail: the display is what is seen.
from landryl.combat import PROJECTILE_STEP
from landryl.moves import TRAIL_JOIN

TRAIL_STEPS = round(TRAIL_JOIN / PROJECTILE_STEP)
scoreboard players add @s weapons.p.steps 1
execute if score @s weapons.p.trail matches 1.. if score @s weapons.p.steps matches ..(TRAIL_STEPS) run function weapons:combat/projectile/trail
execute if score @s weapons.p.trail matches 1.. if score @s weapons.p.steps matches (TRAIL_STEPS + 1).. run particle minecraft:end_rod ~ ~ ~ 0 0 0 0 1 force
execute unless score @s weapons.p.trail matches 1.. unless entity @s[tag=weapons.thrown] unless entity @s[type=minecraft:item_display] run particle minecraft:end_rod ~ ~ ~ 0 0 0 0 1 force
execute unless score @s weapons.p.wide matches 1.. positioned ~-0.5 ~-0.5 ~-0.5 as @e[dx=0, dy=0, dz=0, type=!#weapons:not_target, tag=!weapons.projectile, tag=!weapons.thing, tag=!weapons.companion] unless score @s weapons.pid = #owner weapons.calc unless entity @s[type=player, gamemode=spectator] run tag @s add weapons.target
execute if score @s weapons.p.wide matches 1.. positioned ~-1.5 ~-1 ~-1.5 as @e[dx=2, dy=1, dz=2, type=!#weapons:not_target, tag=!weapons.projectile, tag=!weapons.thing, tag=!weapons.companion] unless score @s weapons.pid = #owner weapons.calc unless entity @s[type=player, gamemode=spectator] run tag @s add weapons.target
execute if score @s weapons.p.mend matches 1.. run function weapons:combat/projectile/mend
execute if score @s weapons.p.pierce matches 1.. run return run function weapons:combat/projectile/pierce
execute if entity @e[tag=weapons.target] run return run function weapons:combat/projectile/impact
# a missile of an Arcanist with Refraction bounces once off water too (weapons:node/focus/refraction)
execute if entity @s[tag=weapons.node.refraction] if block ~ ~ ~ minecraft:water if function weapons:node/focus/refraction/deflect run return 0
execute unless block ~ ~ ~ #weapons:passable run return run function weapons:combat/projectile/hit_block
return 0
