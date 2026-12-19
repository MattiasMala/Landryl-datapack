execute unless block ^ ^ ^0.25 #weapons:passable run return run function weapons:ability/focus/arcane_orb/stop
tp @s ^ ^ ^0.25
scoreboard players operation #t weapons.calc = @s weapons.t.age
scoreboard players set #n weapons.calc 2
scoreboard players operation #t weapons.calc %= #n weapons.calc
scoreboard players set #efficiency weapons.calc 100
execute as @a[tag=weapons.master, limit=1] run function weapons:ability/efficiency
execute if score #t weapons.calc matches 0 at @s as @e[distance=0.6..4, type=!#weapons:not_target, type=!player, tag=!weapons.thing] run function weapons:ability/focus/arcane_orb/tick/nested_execute_0
scoreboard players operation #t weapons.calc = @s weapons.t.age
scoreboard players set #n weapons.calc 10
scoreboard players operation #t weapons.calc %= #n weapons.calc
execute if score #t weapons.calc matches 0 at @s run function weapons:ability/focus/arcane_orb/pulse
function weapons:node/focus/spell_eater/tick
