scoreboard players set #gamble.on weapons.calc 0
execute as @a[tag=weapons.owner, limit=1] if score @s weapons.node.acies.gambler_s_luck matches 1.. if score @s weapons.attack matches 3 run scoreboard players set #gamble.on weapons.calc 1
execute unless score #gamble.on weapons.calc matches 1 run return 0
execute store result score #gamble.roll weapons.calc run random value 600..1600
scoreboard players operation #hit_damage weapons.calc *= #gamble.roll weapons.calc
scoreboard players operation #hit_damage weapons.calc /= #thousand weapons.calc
