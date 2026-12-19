execute anchored eyes positioned ^ ^ ^ anchored feet run function weapons:move/area/line_5
scoreboard players set #s.factor weapons.calc 1500
scoreboard players set #s.push weapons.calc 0
function weapons:move/strike
execute anchored eyes positioned ^-0.2 ^-0.3 ^0.5 anchored feet unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/147
playsound minecraft:entity.player.attack.strong player @a ~ ~ ~ 0.8 1
