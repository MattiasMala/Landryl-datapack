execute unless score #lum.heal weapons.calc matches 1.. run return 0
scoreboard players set #lum.heal weapons.calc 0
execute unless score #lum.spark weapons.calc matches 1 run return 0
scoreboard players set #lum.spark weapons.calc 0
execute as @a[tag=weapons.lum.healed] at @s run function weapons:node/focus/guiding_light/spark
tag @a[tag=weapons.lum.healed] remove weapons.lum.healed
