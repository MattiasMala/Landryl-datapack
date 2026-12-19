scoreboard players add @s weapons.a.souls 2
function weapons:node/hasta/soul_lantern/spill
execute if score @s weapons.a.souls matches 6.. run scoreboard players set @s weapons.a.souls 5
execute at @s run function weapons:ability/hasta/reap/souls
particle minecraft:soul ~ ~0.8 ~ 0.2 0.3 0.2 0.03 4
playsound minecraft:particle.soul_escape player @a ~ ~ ~ 1 0.8
