function weapons:tree/gravis/points
function weapons:tree/gravis/node/unbreakable/state
execute if score #state weapons.calc matches 1 run scoreboard players add @s weapons.node.gravis.unbreakable 1
execute if score #state weapons.calc matches 1 run playsound minecraft:block.enchantment_table.use master @s ~ ~ ~ 1 1.3
execute unless score #state weapons.calc matches 2 run function weapons:loadout/gravis/use/2
execute if score #state weapons.calc matches 0 run playsound minecraft:block.note_block.bass master @s ~ ~ ~ 1 0.7
execute if score #state weapons.calc matches 2 run playsound minecraft:block.note_block.bass master @s ~ ~ ~ 1 0.7
function weapons:tree/gravis/open
