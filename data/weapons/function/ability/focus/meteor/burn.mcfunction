particle minecraft:flame ~ ~0.3 ~ 2 0.2 2 0.01 4
particle minecraft:smoke ~ ~0.5 ~ 2 0.3 2 0.01 2
scoreboard players operation #t weapons.calc = @s weapons.t.age
scoreboard players set #n weapons.calc 20
scoreboard players operation #t weapons.calc %= #n weapons.calc
execute unless score #t weapons.calc matches 0 run return 0
tag @e[distance=..4, type=!#weapons:not_target, type=!player, tag=!weapons.thing] add weapons.target
execute if score @s weapons.a.fuel_wider matches 1.. run function weapons:node/focus/fuel/wider
scoreboard players set #s.factor weapons.calc 400
scoreboard players set #s.push weapons.calc 0
execute as @a[tag=weapons.master, limit=1] run function weapons:combat/strike
execute at @e[tag=weapons.struck] unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/99
