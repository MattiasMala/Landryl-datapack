execute positioned ^ ^ ^0.25 unless predicate weapons:free run return run function weapons:ability/focus/arcane_orb/stop
tp @s ^ ^ ^0.25
scoreboard players operation #t weapons.calc = @s weapons.t.age
scoreboard players set #n weapons.calc 2
scoreboard players operation #t weapons.calc %= #n weapons.calc
scoreboard players set #efficiency weapons.calc 100
execute as @a[tag=weapons.master, limit=1] run function weapons:ability/efficiency
execute if score #t weapons.calc matches 0 at @s run function weapons:ability/focus/arcane_orb/drag
scoreboard players operation #t weapons.calc = @s weapons.t.age
scoreboard players set #n weapons.calc 10
scoreboard players operation #t weapons.calc %= #n weapons.calc
execute if score #t weapons.calc matches 0 at @s run function weapons:ability/focus/arcane_orb/pulse
function weapons:node/focus/spell_eater/tick
