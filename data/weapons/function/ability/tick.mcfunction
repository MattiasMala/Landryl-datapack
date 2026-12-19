scoreboard players set @a[scores={weapons.impulse=1..}] weapons.impulse 0
execute as @a[scores={weapons.launch=1..}] at @s run function weapons:ability/launch/push
execute as @a[scores={weapons.cast=1..}] at @s run function weapons:ability/queued
execute as @a[scores={weapons.channel=1..}] at @s run function weapons:ability/channel/tick
function weapons:ability/timers
execute as @a at @s run function weapons:ability/mana/tick
execute as @e[tag=weapons.marked] at @s run function weapons:ability/mark/tick
execute as @e[tag=weapons.thing] at @s run function weapons:ability/thing/tick
scoreboard players set @a weapons.range_more 0
function weapons:ability/each/tick
execute at @e[type=#weapons:projectile, tag=weapons.kindled] run particle minecraft:flame ~ ~ ~ 0.05 0.05 0.05 0.01 2 force
