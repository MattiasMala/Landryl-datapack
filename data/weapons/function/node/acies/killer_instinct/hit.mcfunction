scoreboard players set #ki weapons.calc 0
execute as @a[tag=weapons.owner, limit=1] if score @s weapons.node.acies.killer_instinct matches 1.. if score @s weapons.attack matches 3 run scoreboard players operation #ki weapons.calc = @s weapons.node.acies.killer_instinct
execute unless score #ki weapons.calc matches 1.. run return 0
execute store result score #hp weapons.calc run data get entity @s Health 200
execute store result score #full weapons.calc run attribute @s minecraft:max_health get 100
execute unless score #hp weapons.calc < #full weapons.calc run return 0
scoreboard players set #t weapons.calc 60
scoreboard players operation #t weapons.calc *= #ki weapons.calc
scoreboard players add #t weapons.calc 1000
scoreboard players operation #hit_damage weapons.calc *= #t weapons.calc
scoreboard players operation #hit_damage weapons.calc /= #thousand weapons.calc
