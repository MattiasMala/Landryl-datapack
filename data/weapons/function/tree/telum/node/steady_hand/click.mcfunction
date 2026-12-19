function weapons:tree/telum/points
function weapons:tree/telum/node/steady_hand/state
execute if score #state weapons.calc matches 1 run scoreboard players add @s weapons.node.telum.steady_hand 1
execute if score #state weapons.calc matches 1 run scoreboard players set @s weapons.held_uid -1
execute if score #state weapons.calc matches 1 run playsound minecraft:block.enchantment_table.use master @s ~ ~ ~ 1 1.3
execute if score #state weapons.calc matches 0 run playsound minecraft:block.note_block.bass master @s ~ ~ ~ 1 0.7
execute if score #state weapons.calc matches 2 run playsound minecraft:block.note_block.bass master @s ~ ~ ~ 1 0.7
function weapons:tree/telum/open
