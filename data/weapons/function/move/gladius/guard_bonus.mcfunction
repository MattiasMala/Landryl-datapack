scoreboard players set #t weapons.calc 300
scoreboard players operation #t weapons.calc *= @s weapons.guard
scoreboard players operation #m.factor weapons.calc += #t weapons.calc
scoreboard players set @s weapons.guard 0
scoreboard players operation #owner weapons.calc = @s weapons.pid
execute as @e[type=minecraft:item_display, tag=weapons.guard] if score @s weapons.vfx.owner = #owner weapons.calc run kill @s
execute anchored eyes positioned ^ ^-0.3 ^1 anchored feet unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/152
