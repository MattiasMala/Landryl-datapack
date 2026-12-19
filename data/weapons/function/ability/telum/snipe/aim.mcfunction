scoreboard players set @s weapons.busy 2
execute anchored eyes positioned ^ ^ ^1.2 run particle minecraft:end_rod ~ ~ ~ 0.02 0.02 0.02 0 1 force
execute if score @s weapons.channel_t matches 59.. anchored eyes positioned ^ ^ ^1.2 run particle minecraft:dust{color: [1.0d, 0.8d, 0.2d], scale: 1.5d} ~ ~ ~ 0.05 0.05 0.05 0 2 force
execute if score @s weapons.channel_t matches 59 run playsound minecraft:block.note_block.chime player @s ~ ~ ~ 1 1.6
