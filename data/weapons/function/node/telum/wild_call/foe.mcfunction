scoreboard players set #wild.mad weapons.calc 0
execute if entity @s[type=#weapons:monster] run scoreboard players set #wild.mad weapons.calc 1
execute on target if entity @s[type=minecraft:player] if score @s weapons.pid = #wild.owner weapons.calc run scoreboard players set #wild.mad weapons.calc 1
execute on target if entity @s[tag=weapons.companion] if score @s weapons.t.owner = #wild.owner weapons.calc run scoreboard players set #wild.mad weapons.calc 1
execute unless score #wild.mad weapons.calc matches 1 run return 0
execute store result score #wild.left weapons.calc run data get entity @s Health 1000
execute unless score #wild.left weapons.calc matches 1.. run return 0
tag @s add weapons.wild_foe
