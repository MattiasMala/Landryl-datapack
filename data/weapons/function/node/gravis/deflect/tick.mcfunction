execute unless score @s weapons.node.gravis.deflect matches 1.. run return 0
execute unless score @s weapons.attack matches 5 run return 0
execute unless score @s weapons.a.bracing matches 1 run return 0
execute at @s run function weapons:node/gravis/deflect/catch
