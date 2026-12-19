execute if data storage weapons:tmp piece.earth run scoreboard players add @s weapons.pieces.earth 1
execute if data storage weapons:tmp piece.thunder run scoreboard players add @s weapons.pieces.thunder 1
execute if data storage weapons:tmp piece.water run scoreboard players add @s weapons.pieces.water 1
execute if data storage weapons:tmp piece.fire run scoreboard players add @s weapons.pieces.fire 1
execute if data storage weapons:tmp piece.air run scoreboard players add @s weapons.pieces.air 1
execute if data storage weapons:tmp piece.light run scoreboard players add @s weapons.pieces.light 1
execute if data storage weapons:tmp piece.darkness run scoreboard players add @s weapons.pieces.darkness 1
execute if data storage weapons:tmp piece.elemental run scoreboard players add @s weapons.pieces.elemental 1
scoreboard players set #wheel weapons.calc 0
execute if data storage weapons:tmp piece.water run scoreboard players add #wheel weapons.calc 20
execute if data storage weapons:tmp piece.thunder run scoreboard players remove #wheel weapons.calc 20
scoreboard players operation @s weapons.wheel.earth += #wheel weapons.calc
scoreboard players set #wheel weapons.calc 0
execute if data storage weapons:tmp piece.earth run scoreboard players add #wheel weapons.calc 20
execute if data storage weapons:tmp piece.air run scoreboard players remove #wheel weapons.calc 20
scoreboard players operation @s weapons.wheel.thunder += #wheel weapons.calc
scoreboard players set #wheel weapons.calc 0
execute if data storage weapons:tmp piece.fire run scoreboard players add #wheel weapons.calc 20
execute if data storage weapons:tmp piece.earth run scoreboard players remove #wheel weapons.calc 20
scoreboard players operation @s weapons.wheel.water += #wheel weapons.calc
scoreboard players set #wheel weapons.calc 0
execute if data storage weapons:tmp piece.air run scoreboard players add #wheel weapons.calc 20
execute if data storage weapons:tmp piece.water run scoreboard players remove #wheel weapons.calc 20
scoreboard players operation @s weapons.wheel.fire += #wheel weapons.calc
scoreboard players set #wheel weapons.calc 0
execute if data storage weapons:tmp piece.thunder run scoreboard players add #wheel weapons.calc 20
execute if data storage weapons:tmp piece.fire run scoreboard players remove #wheel weapons.calc 20
scoreboard players operation @s weapons.wheel.air += #wheel weapons.calc
