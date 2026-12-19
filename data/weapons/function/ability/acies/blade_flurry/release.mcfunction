execute if score @s weapons.a.flurry matches ..0 run return 0
execute anchored eyes positioned ^ ^ ^ anchored feet run function weapons:move/area/single_3
scoreboard players set #s.factor weapons.calc 500
scoreboard players operation #s.factor weapons.calc *= @s weapons.a.flurry
function weapons:combat/strike
scoreboard players operation #flurry.n weapons.calc = @s weapons.a.flurry
scoreboard players set @s weapons.a.flurry 0
execute at @e[tag=weapons.struck] positioned ~ ~1 ~ run function weapons:ability/acies/blade_flurry/release/nested_execute_0
playsound minecraft:entity.player.attack.crit player @a ~ ~ ~ 0.9 1.4
execute at @e[tag=weapons.struck, sort=nearest, limit=1] run function weapons:impact/hit/3
execute if score @s weapons.a.double matches 1.. run function weapons:ability/acies/shadow_double/flurry_echo
