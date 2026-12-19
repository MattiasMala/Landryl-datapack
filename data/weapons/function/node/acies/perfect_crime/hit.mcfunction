scoreboard players set #crime weapons.calc 0
execute as @a[tag=weapons.owner, limit=1] if score @s weapons.node.acies.perfect_crime matches 1.. if score @s weapons.attack matches 3 run scoreboard players set #crime weapons.calc 1
execute unless score #crime weapons.calc matches 1 run return 0
execute if score #hit_crit weapons.calc matches 1 run return run function weapons:node/acies/perfect_crime/crit
scoreboard players set #t weapons.calc 800
scoreboard players operation #hit_damage weapons.calc *= #t weapons.calc
scoreboard players operation #hit_damage weapons.calc /= #thousand weapons.calc
