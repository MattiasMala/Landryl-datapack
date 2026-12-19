scoreboard players set #far weapons.calc 0
execute as @a[tag=weapons.owner, limit=1] if score @s weapons.node.hasta.far_shot matches 1.. if score @s weapons.attack matches 6 run scoreboard players set #far weapons.calc 1
execute unless score #far weapons.calc matches 1 run return 0
scoreboard players set #far weapons.calc 1000
execute if entity @a[tag=weapons.owner, distance=3..4] run scoreboard players set #far weapons.calc 1030
execute if entity @a[tag=weapons.owner, distance=4..5] run scoreboard players set #far weapons.calc 1060
execute if entity @a[tag=weapons.owner, distance=5..6] run scoreboard players set #far weapons.calc 1090
execute if entity @a[tag=weapons.owner, distance=6..7] run scoreboard players set #far weapons.calc 1120
execute if entity @a[tag=weapons.owner, distance=7..8] run scoreboard players set #far weapons.calc 1150
execute if entity @a[tag=weapons.owner, distance=8..9] run scoreboard players set #far weapons.calc 1180
execute if entity @a[tag=weapons.owner, distance=9..10] run scoreboard players set #far weapons.calc 1210
execute if entity @a[tag=weapons.owner, distance=10..11] run scoreboard players set #far weapons.calc 1240
execute if entity @a[tag=weapons.owner, distance=11..12] run scoreboard players set #far weapons.calc 1270
execute if entity @a[tag=weapons.owner, distance=12..] run scoreboard players set #far weapons.calc 1300
execute if entity @a[tag=weapons.owner, distance=..2] run scoreboard players set #far weapons.calc 850
execute if score #far weapons.calc matches 1000 run return 0
scoreboard players operation #hit_damage weapons.calc *= #far weapons.calc
scoreboard players operation #hit_damage weapons.calc /= #thousand weapons.calc
