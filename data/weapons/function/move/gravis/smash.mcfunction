scoreboard players set #slam.n weapons.calc 7
scoreboard players set #slam.r weapons.calc 4
execute if function weapons:node/gravis/slam/claim run return 0
execute anchored eyes positioned ^ ^ ^ anchored feet run function weapons:move/area/line_4
execute if score #slam.wide weapons.calc matches 1 anchored eyes positioned ^ ^ ^ anchored feet run function weapons:move/area/line_6
scoreboard players set #s.factor weapons.calc 2000
scoreboard players set #s.push weapons.calc 0
function weapons:move/strike
execute positioned ~ ~1.1 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/361
execute rotated ~ 0 positioned ^ ^0.08 ^2.2 run function weapons:move/gravis/smash/nested_execute_0
execute at @e[tag=weapons.struck] positioned ~ ~1 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/240
playsound minecraft:entity.player.attack.crit player @a ~ ~ ~ 0.9 0.6
execute unless score #slam.wide weapons.calc matches 1 run function weapons:impact/hit/49
execute if score #slam.wide weapons.calc matches 1 run function weapons:impact/hit/50
execute rotated ~ 0 positioned ^ ^ ^2 run function weapons:node/gravis/slam
