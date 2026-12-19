execute unless score @s weapons.attack matches 5 run return 0
execute at @s run function weapons:node/gravis/choke_point/test
execute unless score #choke weapons.calc matches 1 run return 0
execute at @s run function weapons:node/gravis/choke_point/wide
