execute unless score @s weapons.attack matches 6 run return 0
execute if score #mana.ability weapons.calc matches 56 at @s if predicate weapons:node/hasta/rainmaker/raining run return run function weapons:node/hasta/rainmaker/halve
execute if score #mana.ability weapons.calc matches 57 at @s if predicate weapons:node/hasta/rainmaker/raining run return run function weapons:node/hasta/rainmaker/halve
return 0
