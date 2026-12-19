tag @e[distance=..3.0, type=#minecraft:impact_projectiles, tag=!weapons.deflect.done] add weapons.deflect.caught
execute rotated ~ 0 positioned ^ ^ ^1000 run tag @e[tag=weapons.deflect.caught, distance=1000..] remove weapons.deflect.caught
execute unless entity @e[tag=weapons.deflect.caught] run return 0
tag @s add weapons.deflecting
execute as @e[tag=weapons.deflect.caught] at @s run function weapons:node/gravis/deflect/back
tag @s remove weapons.deflecting
tag @e[tag=weapons.deflect.caught] remove weapons.deflect.caught
playsound minecraft:item.shield.block player @a ~ ~ ~ 0.9 1.3
