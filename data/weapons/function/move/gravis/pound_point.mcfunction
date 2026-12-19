scoreboard players set #found weapons.calc 0
execute if score #found weapons.calc matches 0 positioned ^ ^ ^0.5 unless block ~ ~ ~ #weapons:passable positioned ^ ^ ^-0.5 run function weapons:move/gravis/pound_here
execute if score #found weapons.calc matches 0 positioned ^ ^ ^1.0 unless block ~ ~ ~ #weapons:passable positioned ^ ^ ^-0.5 run function weapons:move/gravis/pound_here
execute if score #found weapons.calc matches 0 positioned ^ ^ ^1.5 unless block ~ ~ ~ #weapons:passable positioned ^ ^ ^-0.5 run function weapons:move/gravis/pound_here
execute if score #found weapons.calc matches 0 positioned ^ ^ ^2.0 unless block ~ ~ ~ #weapons:passable positioned ^ ^ ^-0.5 run function weapons:move/gravis/pound_here
execute if score #found weapons.calc matches 0 positioned ^ ^ ^2.5 unless block ~ ~ ~ #weapons:passable positioned ^ ^ ^-0.5 run function weapons:move/gravis/pound_here
execute if score #found weapons.calc matches 0 positioned ^ ^ ^3.0 unless block ~ ~ ~ #weapons:passable positioned ^ ^ ^-0.5 run function weapons:move/gravis/pound_here
execute if score #found weapons.calc matches 0 positioned ^ ^ ^3.5 unless block ~ ~ ~ #weapons:passable positioned ^ ^ ^-0.5 run function weapons:move/gravis/pound_here
execute if score #found weapons.calc matches 0 positioned ^ ^ ^4.0 unless block ~ ~ ~ #weapons:passable positioned ^ ^ ^-0.5 run function weapons:move/gravis/pound_here
execute if score #found weapons.calc matches 0 positioned ^ ^ ^4.0 run function weapons:move/gravis/pound_here
