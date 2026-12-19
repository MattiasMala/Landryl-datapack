execute anchored eyes positioned ^ ^ ^ anchored feet run function weapons:move/area/line_7
tag @e[tag=weapons.target] add weapons.slipped
tag @e[tag=weapons.target] remove weapons.target
execute as @e[tag=weapons.slipped] positioned as @s run function weapons:node/gladius/slipstream/drag/nested_execute_0
execute at @e[tag=weapons.slipped] positioned ~ ~1 ~ run particle minecraft:dust{color: [0.337d, 0.839d, 0.761d], scale: 1.0d} ~ ~ ~ 0.4 0.2 0.4 0 4 force
tag @e[tag=weapons.slipped] remove weapons.slipped
