scoreboard players set #way.step weapons.calc 0
execute positioned ^ ^ ^0.5 if function weapons:move/way/room run return run function weapons:move/way/ahead
execute positioned ^ ^ ^0.5 if block ~ ~ ~ #weapons:barrier unless block ~ ~ ~ #weapons:openable[open=true] run return 0
execute positioned ~ ~-1 ~ if predicate weapons:free run return 0
execute positioned ~ ~2 ~ if predicate weapons:free positioned ~ ~-2 ~ positioned ^ ^ ^0.5 positioned ~ ~1 ~ if function weapons:move/way/room run return run function weapons:move/way/ahead
