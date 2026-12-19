scoreboard players operation #seek weapons.calc = @s weapons.t.target
execute as @e[distance=..48, type=!#weapons:not_target, type=!player] if score @s weapons.eid = #seek weapons.calc run tag @s add weapons.sought
execute unless entity @e[tag=weapons.sought] run return run function weapons:ability/hasta/death_grip/broken
execute if score @s weapons.t.a matches 1 at @a[tag=weapons.master, limit=1] positioned ~ ~1.1 ~ run function weapons:ability/hasta/death_grip/place/1
execute if score @s weapons.t.a matches 2 at @a[tag=weapons.master, limit=1] positioned ~ ~1.1 ~ run function weapons:ability/hasta/death_grip/place/2
execute if score @s weapons.t.a matches 3 at @a[tag=weapons.master, limit=1] positioned ~ ~1.1 ~ run function weapons:ability/hasta/death_grip/place/3
execute if score @s weapons.t.a matches 4 at @a[tag=weapons.master, limit=1] positioned ~ ~1.1 ~ run function weapons:ability/hasta/death_grip/place/4
execute if score @s weapons.t.a matches 5 at @a[tag=weapons.master, limit=1] positioned ~ ~1.1 ~ run function weapons:ability/hasta/death_grip/place/5
execute if score @s weapons.t.a matches 6 at @a[tag=weapons.master, limit=1] positioned ~ ~1.1 ~ run function weapons:ability/hasta/death_grip/place/6
execute if score @s weapons.t.a matches 7 at @a[tag=weapons.master, limit=1] positioned ~ ~1.1 ~ run function weapons:ability/hasta/death_grip/place/7
execute if score @s weapons.t.a matches 8 at @a[tag=weapons.master, limit=1] positioned ~ ~1.1 ~ run function weapons:ability/hasta/death_grip/place/8
execute if score @s weapons.t.a matches 9 at @a[tag=weapons.master, limit=1] positioned ~ ~1.1 ~ run function weapons:ability/hasta/death_grip/place/9
execute if score @s weapons.t.a matches 10 at @a[tag=weapons.master, limit=1] positioned ~ ~1.1 ~ run function weapons:ability/hasta/death_grip/place/10
execute if score @s weapons.t.a matches 11 at @a[tag=weapons.master, limit=1] positioned ~ ~1.1 ~ run function weapons:ability/hasta/death_grip/place/11
execute if score @s weapons.t.a matches 12 at @a[tag=weapons.master, limit=1] positioned ~ ~1.1 ~ run function weapons:ability/hasta/death_grip/place/12
execute if score @s weapons.t.a matches 13 at @a[tag=weapons.master, limit=1] positioned ~ ~1.1 ~ run function weapons:ability/hasta/death_grip/place/13
execute if score @s weapons.t.a matches 14 at @a[tag=weapons.master, limit=1] positioned ~ ~1.1 ~ run function weapons:ability/hasta/death_grip/place/14
execute if score @s weapons.t.a matches 15 at @a[tag=weapons.master, limit=1] positioned ~ ~1.1 ~ run function weapons:ability/hasta/death_grip/place/15
tag @e[tag=weapons.sought] remove weapons.sought
