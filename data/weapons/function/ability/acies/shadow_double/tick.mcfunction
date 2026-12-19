particle minecraft:smoke ~ ~1 ~ 0.25 0.5 0.25 0.01 2
scoreboard players operation #t weapons.calc = @s weapons.t.age
scoreboard players set #n weapons.calc 10
scoreboard players operation #t weapons.calc %= #n weapons.calc
execute if score #t weapons.calc matches 1 run function weapons:ability/acies/shadow_double/lure
execute if score @s weapons.a.double_umbral matches 1.. run function weapons:ability/acies/shadow_double/umbral
execute if score @s weapons.a.double_dash matches 1.. run return run function weapons:ability/acies/shadow_double/dash
execute if score @s weapons.a.double_riposte matches 1.. run return run function weapons:ability/acies/shadow_double/guard
execute if score @s weapons.a.double_spree matches 1.. run return run function weapons:ability/acies/shadow_double/spree
function weapons:ability/acies/shadow_double/fight
