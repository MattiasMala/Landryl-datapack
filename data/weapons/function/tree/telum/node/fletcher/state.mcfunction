scoreboard players add @s weapons.node.telum.fletcher 0
scoreboard players operation #level weapons.calc = @s weapons.node.telum.fletcher
scoreboard players set #near weapons.calc 0
execute if score @s weapons.node.telum.one_shot matches 1.. run scoreboard players add #near weapons.calc 1
execute if score @s weapons.node.telum.pin matches 1.. run scoreboard players add #near weapons.calc 1
scoreboard players set #state weapons.calc 0
execute if score #near weapons.calc matches 1.. run scoreboard players set #state weapons.calc 1
execute if score #level weapons.calc matches 1.. run scoreboard players set #state weapons.calc 1
execute if score #state weapons.calc matches 1 unless score #points weapons.calc matches 1.. run scoreboard players set #state weapons.calc 2
execute if score #level weapons.calc matches 2.. run scoreboard players set #state weapons.calc 3
