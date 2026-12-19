scoreboard players operation #frame_tick weapons.calc = @s weapons.vfx.age
scoreboard players set #t weapons.calc 2
scoreboard players operation #frame_tick weapons.calc %= #t weapons.calc
execute at @s run particle minecraft:dust{color: [0.949d, 0.831d, 0.416d], scale: 1.0d} ~ ~ ~ 0.1 0.1 0.1 0 1 force
execute unless score #displays weapons.option matches 0 at @s summon minecraft:item_display run function weapons:vfx/new/313
