scoreboard players add @s weapons.node.telum.demolitionist 0
scoreboard players operation #level weapons.calc = @s weapons.node.telum.demolitionist
scoreboard players set #near weapons.calc 0
execute if score @s weapons.node.telum.long_fuse matches 1.. run scoreboard players add #near weapons.calc 1
execute if score @s weapons.node.telum.wide_blast matches 1.. run scoreboard players add #near weapons.calc 1
execute if score @s weapons.node.telum.tinkerer matches 1.. run scoreboard players add #near weapons.calc 1
scoreboard players set #state weapons.calc 0
execute if score #near weapons.calc matches 2.. run scoreboard players set #state weapons.calc 1
execute if score #level weapons.calc matches 1.. run scoreboard players set #state weapons.calc 1
execute if score #state weapons.calc matches 1 unless score #points weapons.calc matches 5.. run scoreboard players set #state weapons.calc 2
execute if score #level weapons.calc matches 1.. run scoreboard players set #state weapons.calc 3
