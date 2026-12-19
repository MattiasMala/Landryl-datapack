execute unless score @s weapons.attack matches 4 run return 0
execute unless score #s.count weapons.calc matches 1.. run return 0
execute unless predicate weapons:daybreak run return 0
execute if score @s weapons.move matches 26 run function weapons:node/gladius/daybreak/blow
execute if score @s weapons.a.wrath matches 1.. run function weapons:node/gladius/daybreak/bolts
