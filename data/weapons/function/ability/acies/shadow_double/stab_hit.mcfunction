tp @e[tag=weapons.copying, limit=1] ~ ~ ~ ~ ~
execute as @e[tag=weapons.copying, limit=1] run function weapons:ability/acies/shadow_double/stab_hit/nested_execute_0
function weapons:ability/acies/shadow_double/rhythm
scoreboard players operation #s.factor weapons.calc = @e[tag=weapons.copying, limit=1] weapons.a.image_factor
execute if entity @e[tag=weapons.copying, tag=weapons.double, limit=1] run scoreboard players set @s weapons.a.double_acting 1
function weapons:combat/strike
scoreboard players set @s weapons.a.double_acting 0
execute if score #s.count weapons.calc matches 1.. as @e[tag=weapons.copying, tag=weapons.double, limit=1] if score @s weapons.a.double_stepped matches 1.. run function weapons:ability/acies/shadow_double/stepped
