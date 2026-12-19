scoreboard players add @s weapons.node.focus.refraction 0
scoreboard players operation #level weapons.calc = @s weapons.node.focus.refraction
scoreboard players set #near weapons.calc 0
execute if score @s weapons.node.focus.wand_beam matches 1.. run scoreboard players add #near weapons.calc 1
execute if score @s weapons.node.focus.arcane_orb matches 1.. run scoreboard players add #near weapons.calc 1
scoreboard players set #state weapons.calc 0
execute if score #near weapons.calc matches 1.. run scoreboard players set #state weapons.calc 1
execute if score #level weapons.calc matches 1.. run scoreboard players set #state weapons.calc 1
execute if score #state weapons.calc matches 1 unless score #points weapons.calc matches 2.. run scoreboard players set #state weapons.calc 2
execute if score #level weapons.calc matches 1.. run scoreboard players set #state weapons.calc 3
