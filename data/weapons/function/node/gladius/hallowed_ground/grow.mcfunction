scoreboard players add @s weapons.t.life 40
scoreboard players add @s weapons.a.hallowed_ground.wider 1
execute at @s positioned ~ ~0.1 ~ run function weapons:node/gladius/hallowed_ground/grow/nested_execute_0
execute at @s run playsound minecraft:block.amethyst_block.resonate player @a ~ ~ ~ 0.7 0.9
