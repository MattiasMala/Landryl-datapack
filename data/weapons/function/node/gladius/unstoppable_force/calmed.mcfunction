execute unless score #hit_crit weapons.calc matches 1 run return 0
scoreboard players set #calm weapons.calc 0
execute as @a[tag=weapons.owner, limit=1] if score @s weapons.node.gladius.unstoppable_force matches 1.. if score @s weapons.attack matches 4 run scoreboard players set #calm weapons.calc 1
execute unless score #calm weapons.calc matches 1 run return 0
scoreboard players operation #hit_damage weapons.calc *= #thousand weapons.calc
scoreboard players operation #hit_damage weapons.calc /= #p.critx weapons.calc
scoreboard players set #hit_crit weapons.calc 0
