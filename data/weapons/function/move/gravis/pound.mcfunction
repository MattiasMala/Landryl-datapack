scoreboard players set #slam.n weapons.calc 6
scoreboard players set #slam.r weapons.calc 6
execute if function weapons:node/gravis/slam/claim run return 0
execute anchored eyes positioned ^ ^ ^ anchored feet run function weapons:move/gravis/pound_point
scoreboard players set #s.factor weapons.calc 1000
scoreboard players set #s.push weapons.calc 0
function weapons:move/strike
function weapons:node/gravis/slam/at_spot
