scoreboard players set #t weapons.calc 800
scoreboard players operation #s.factor weapons.calc *= #t weapons.calc
scoreboard players operation #s.factor weapons.calc /= #thousand weapons.calc
scoreboard players set #p.burst weapons.calc 4
scoreboard players set #p.event weapons.calc 13
execute anchored eyes positioned ^ ^-0.2 ^1 anchored feet unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/337
