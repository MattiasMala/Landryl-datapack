function weapons:move/focus/load
scoreboard players set #p.trail weapons.calc 2
execute anchored eyes positioned ^ ^ ^0.3 rotated ~-12 ~ summon minecraft:marker run function weapons:combat/projectile/new
scoreboard players set #p.trail weapons.calc 1
execute anchored eyes positioned ^ ^ ^0.3 rotated ~ ~ summon minecraft:marker run function weapons:combat/projectile/new
scoreboard players set #p.trail weapons.calc 3
execute anchored eyes positioned ^ ^ ^0.3 rotated ~12 ~ summon minecraft:marker run function weapons:combat/projectile/new
execute anchored eyes rotated ~-12 ~ positioned ^ ^-0.25 ^0.9 anchored feet unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/351
execute anchored eyes rotated ~ ~ positioned ^ ^-0.25 ^0.9 anchored feet unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/351
execute anchored eyes rotated ~12 ~ positioned ^ ^-0.25 ^0.9 anchored feet unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/351
playsound minecraft:entity.evoker.cast_spell player @a ~ ~ ~ 0.7 1.5
