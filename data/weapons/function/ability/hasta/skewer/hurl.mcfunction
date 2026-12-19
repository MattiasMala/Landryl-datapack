scoreboard players operation #me weapons.calc = @s weapons.pid
execute as @e[distance=..64, type=!#weapons:not_target, type=!player] if score @s weapons.a.skewered = #me weapons.calc run scoreboard players set @s weapons.a.skewered 0
function weapons:combat/payload
scoreboard players set #s.factor weapons.calc 3000
function weapons:move/scale
scoreboard players set #p.life weapons.calc 15
scoreboard players set #p.pierce weapons.calc 1
scoreboard players set #p.event weapons.calc 7
function weapons:ability/range/flight
function weapons:ability/homing
execute anchored eyes positioned ^ ^ ^0.3 rotated ~ ~ summon minecraft:item_display run function weapons:ability/shot/266
execute anchored eyes positioned ^ ^ ^1.5 run function weapons:ability/hasta/skewer/hurl/nested_execute_0
playsound minecraft:item.trident.throw player @a ~ ~ ~ 1 0.7
function weapons:impact/hit/40
