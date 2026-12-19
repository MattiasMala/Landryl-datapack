execute at @e[tag=weapons.prey, limit=1] facing entity @s feet rotated ~ 0 positioned ^ ^ ^-1.5 run summon minecraft:marker ~ ~ ~ {Tags: ["weapons.way.goal"]}
function weapons:move/way
execute if score #way weapons.calc matches 1 run return run function weapons:ability/acies/shadow_double/spree_step
function weapons:move/way/done
scoreboard players operation @e[tag=weapons.prey] weapons.a.double_spree_cut = #me weapons.calc
execute unless entity @e[tag=weapons.prey, distance=..3] run return 0
function weapons:ability/acies/shadow_double/spree_land
