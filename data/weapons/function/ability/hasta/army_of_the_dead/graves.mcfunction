execute unless entity @e[type=minecraft:marker, tag=weapons.grave, limit=1] run return 0
execute store result score #now weapons.calc run time query gametime
execute as @e[type=minecraft:marker, tag=weapons.grave] run function weapons:ability/hasta/army_of_the_dead/old
