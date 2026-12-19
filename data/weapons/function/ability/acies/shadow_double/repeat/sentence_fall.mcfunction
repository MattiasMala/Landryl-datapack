scoreboard players operation #sentence weapons.calc = @s weapons.a.d_sentence_sum
scoreboard players set @s weapons.a.d_sentence_sum 0
scoreboard players set #t weapons.calc 400
scoreboard players operation #sentence weapons.calc *= #t weapons.calc
scoreboard players operation #sentence weapons.calc /= #thousand weapons.calc
scoreboard players set #t weapons.calc 400
scoreboard players operation #sentence weapons.calc *= #t weapons.calc
scoreboard players operation #sentence weapons.calc /= #thousand weapons.calc
execute if score #sentence weapons.calc matches ..0 run return 0
tag @s add weapons.sentenced
scoreboard players operation #owner weapons.calc = @s weapons.a.d_sentenced.by
execute as @a if score @s weapons.pid = #owner weapons.calc run function weapons:ability/acies/shadow_double/repeat/sentence_hit
tag @s remove weapons.sentenced
execute positioned ~ ~1 ~ run function weapons:ability/acies/shadow_double/repeat/sentence_fall/nested_execute_0
function weapons:impact/hit/8
