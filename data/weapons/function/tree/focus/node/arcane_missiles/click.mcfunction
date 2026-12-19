function weapons:tree/focus/points
function weapons:tree/focus/node/arcane_missiles/state
execute if score #state weapons.calc matches 1 run scoreboard players add @s weapons.node.focus.arcane_missiles 1
execute if score #state weapons.calc matches 1 run playsound minecraft:block.enchantment_table.use master @s ~ ~ ~ 1 1.3
execute if score #state weapons.calc matches 1 run function weapons:loadout/focus/fill/4
execute if score #state weapons.calc matches 0 run playsound minecraft:block.note_block.bass master @s ~ ~ ~ 1 0.7
execute if score #state weapons.calc matches 2 run playsound minecraft:block.note_block.bass master @s ~ ~ ~ 1 0.7
function weapons:tree/focus/open
