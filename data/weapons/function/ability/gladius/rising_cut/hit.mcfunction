function weapons:move/gladius/arc
scoreboard players set #s.factor weapons.calc 1700
scoreboard players set #s.push weapons.calc 0
function weapons:combat/strike
scoreboard players set @e[tag=weapons.struck] weapons.a.aloft 40
scoreboard players operation @e[tag=weapons.struck] weapons.a.aloft.by = @s weapons.pid
tag @e[tag=weapons.struck] add weapons.marked
function weapons:ability/efficiency
execute as @e[tag=weapons.struck] at @s run function weapons:ability/gladius/rising_cut/hit/nested_execute_0
execute positioned ~ ~1.1 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/138
execute at @e[tag=weapons.struck] unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/139
playsound minecraft:entity.player.attack.sweep player @a ~ ~ ~ 0.9 1.5
execute at @e[tag=weapons.struck, sort=nearest, limit=1] run function weapons:impact/hit/22
