function weapons:tree/telum/points
function weapons:tree/telum/node/sniper_s_mark/state
execute if score #state weapons.calc matches 1 run scoreboard players add @s weapons.node.telum.sniper_s_mark 1
execute if score #state weapons.calc matches 1 run playsound minecraft:block.enchantment_table.use master @s ~ ~ ~ 1 1.3
execute if score #state weapons.calc matches 1 run function weapons:loadout/telum/fill/2
execute if score #state weapons.calc matches 0 run playsound minecraft:block.note_block.bass master @s ~ ~ ~ 1 0.7
execute if score #state weapons.calc matches 2 run playsound minecraft:block.note_block.bass master @s ~ ~ ~ 1 0.7
function weapons:tree/telum/open
