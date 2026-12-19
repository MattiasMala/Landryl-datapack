scoreboard players operation #frame_tick weapons.calc = @s weapons.vfx.age
scoreboard players set #t weapons.calc 4
scoreboard players operation #frame_tick weapons.calc %= #t weapons.calc
execute if score #frame_tick weapons.calc matches 2 run item modify entity @s contents weapons:vfx/frame_1
execute if score #frame_tick weapons.calc matches 0 run item modify entity @s contents weapons:vfx/frame_0
execute at @s run particle minecraft:dust{color: [0.486d, 0.796d, 0.353d], scale: 1.0d} ~ ~ ~ 0.1 0.1 0.1 0 1 force
execute unless score #displays weapons.option matches 0 at @s summon minecraft:item_display run function weapons:vfx/new/265
