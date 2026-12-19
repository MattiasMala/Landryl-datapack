scoreboard players operation #taken weapons.calc = @s weapons.t.target
execute as @e[distance=..16, type=!#weapons:not_target, type=!player] if score @s weapons.eid = #taken weapons.calc run tag @s add weapons.haunted
