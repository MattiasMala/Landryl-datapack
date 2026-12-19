execute unless predicate weapons:node/focus/under_sky run return 0
execute store result score #lum.time weapons.calc run time query day
execute unless score #lum.time weapons.calc matches ..12999 run return 0
scoreboard players add #lum.heal weapons.calc 250
