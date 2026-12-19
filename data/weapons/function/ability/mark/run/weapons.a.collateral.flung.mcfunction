function weapons:node/gravis/collateral/flying
scoreboard players remove @s weapons.a.collateral.flung 1
execute if score @s weapons.a.collateral.flung matches 1.. run scoreboard players set #marked weapons.calc 1
