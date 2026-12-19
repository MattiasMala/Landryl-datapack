function weapons:tree/gladius/points
function weapons:tree/gladius/node/breath_control/state
execute if score #state weapons.calc matches 1 run scoreboard players add @s weapons.node.gladius.breath_control 1
execute if score #state weapons.calc matches 1 run scoreboard players set @s weapons.held_uid -1
execute if score #state weapons.calc matches 1 run playsound minecraft:block.enchantment_table.use master @s ~ ~ ~ 1 1.3
execute if score #state weapons.calc matches 0 run playsound minecraft:block.note_block.bass master @s ~ ~ ~ 1 0.7
execute if score #state weapons.calc matches 2 run playsound minecraft:block.note_block.bass master @s ~ ~ ~ 1 0.7
function weapons:tree/gladius/open
