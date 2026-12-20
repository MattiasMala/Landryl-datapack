execute positioned ^ ^ ^5 run tag @e[distance=..5, type=!#weapons:not_target, type=!player, tag=!weapons.thing, tag=!weapons.companion] add weapons.near
tag @e[type=minecraft:armor_stand, tag=weapons.near, tag=!weapons.dummy] remove weapons.near
execute positioned ~ ~-1 ~ run function weapons:combat/projectile/curve/nested_execute_0
execute positioned ^ ^ ^5 run tag @e[tag=weapons.near, sort=nearest, limit=1] add weapons.sought
tag @e[tag=weapons.near] remove weapons.near
execute unless entity @e[tag=weapons.sought, limit=1] run return 0
scoreboard players set #keep weapons.calc 100
scoreboard players operation #keep weapons.calc -= @s weapons.p.curve
scoreboard players operation #keep weapons.calc *= #thousand weapons.calc
scoreboard players operation #keep weapons.calc /= @s weapons.p.curve
execute store result storage weapons:tmp curve.keep double 0.001 run scoreboard players get #keep weapons.calc
function weapons:combat/projectile/curve/turn with storage weapons:tmp curve
tag @e[tag=weapons.sought] remove weapons.sought
