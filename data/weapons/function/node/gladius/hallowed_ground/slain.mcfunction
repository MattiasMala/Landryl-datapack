scoreboard players set #hallower weapons.calc 0
execute as @a[tag=weapons.owner, limit=1] if score @s weapons.node.gladius.hallowed_ground matches 1.. if score @s weapons.attack matches 4 run scoreboard players operation #hallower weapons.calc = @s weapons.pid
execute unless score #hallower weapons.calc matches 1.. run return 0
execute as @e[tag=weapons.thing] if score @s weapons.t.kind matches 21 if score @s weapons.t.owner = #hallower weapons.calc run function weapons:node/gladius/hallowed_ground/felt
