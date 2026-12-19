scoreboard players set @s weapons.busy 2
scoreboard players operation #t weapons.calc = @s weapons.channel_t
scoreboard players set #n weapons.calc 4
scoreboard players operation #t weapons.calc %= #n weapons.calc
execute unless score #t weapons.calc matches 1 run return 0
scoreboard players set #look weapons.calc 48
function weapons:ability/range/aim
scoreboard players set #look.through weapons.calc 0
function weapons:ability/look
function weapons:combat/payload
scoreboard players set #s.factor weapons.calc 350
function weapons:move/scale
execute as @e[tag=weapons.aim, limit=1] run function weapons:ability/focus/arcane_missiles/lock
function weapons:ability/look/done
scoreboard players set #p.speed weapons.calc 3
scoreboard players set #p.life weapons.calc 24
playsound minecraft:entity.illusioner.cast_spell player @a ~ ~ ~ 0.4 1.8
execute if score #p.home weapons.calc matches 0 run return run function weapons:ability/focus/arcane_missiles/straight
scoreboard players operation #t weapons.calc = @s weapons.channel_t
scoreboard players set #n weapons.calc 8
scoreboard players operation #t weapons.calc %= #n weapons.calc
execute if score #t weapons.calc matches 1 run return run function weapons:ability/focus/arcane_missiles/left
function weapons:ability/focus/arcane_missiles/right
