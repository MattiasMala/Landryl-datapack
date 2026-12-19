scoreboard players set #p.deflect weapons.calc 0
execute unless score @s weapons.node.gladius.deflecting_wind matches 1.. run return 0
execute unless score @s weapons.attack matches 4 run return 0
execute if score @s weapons.casting matches 31 run scoreboard players set #p.deflect weapons.calc 1
