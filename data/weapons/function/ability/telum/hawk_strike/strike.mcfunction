scoreboard players set @s weapons.t.a 1
function weapons:vfx/set/308
tag @e[tag=weapons.sought] add weapons.target
function weapons:node/telum/pets
scoreboard players set #s.factor weapons.calc 1800
scoreboard players set #s.push weapons.calc 0
execute as @a[tag=weapons.master, limit=1] run function weapons:combat/strike
scoreboard players set #main weapons.calc 0
execute as @a[tag=weapons.master, limit=1] run function weapons:ability/telum/hawk_strike/harry_for
scoreboard players operation @s weapons.t.life = @s weapons.t.age
scoreboard players operation @s weapons.t.life += #t.life weapons.calc
execute as @a[tag=weapons.master, limit=1] run function weapons:ability/telum/hawk_strike/strike/nested_execute_0
scoreboard players operation @e[tag=weapons.struck] weapons.a.harried = #t.life weapons.calc
scoreboard players operation @e[tag=weapons.struck] weapons.a.harry_taken = #boost weapons.calc
execute as @e[tag=weapons.struck] at @s run function weapons:ability/telum/hawk_strike/strike/nested_execute_1
execute at @e[tag=weapons.struck] positioned ~ ~1 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/310
playsound minecraft:entity.phantom.bite player @a ~ ~ ~ 0.9 1.4
execute at @e[tag=weapons.struck, sort=nearest, limit=1] run function weapons:impact/hit/38
