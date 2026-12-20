scoreboard players set #launch weapons.calc 41
function weapons:ability/launch/band
function weapons:ability/launch
scoreboard players set @s weapons.a.wall_kick_done 1
scoreboard players set @s weapons.a.wall_kick_sweep 40
execute rotated ~ 0 positioned ^ ^1 ^0.4 unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/168
playsound minecraft:entity.breeze.jump player @a ~ ~ ~ 0.6 1.3
