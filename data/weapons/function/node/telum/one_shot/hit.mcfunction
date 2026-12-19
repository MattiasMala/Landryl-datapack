execute unless score #p.arrow weapons.calc matches 1 run return 0
execute unless score #p.pet weapons.calc matches 0 run return 0
execute store result score #one.hp weapons.calc run data get entity @s Health 1000
execute store result score #one.max weapons.calc run attribute @s minecraft:max_health get 1000
execute as @a[tag=weapons.owner, limit=1] if score @s weapons.node.telum.one_shot matches 1.. if score @s weapons.attack matches 2 run function weapons:node/telum/one_shot/scale
