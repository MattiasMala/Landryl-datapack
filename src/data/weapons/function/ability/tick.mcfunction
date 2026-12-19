# Abilities, every tick (weapons:combat/tick runs it after the right clicks and before the
# attacks): the pushes of the last tick are over and the push of a launch of the last tick
# comes, an ability that waited for an attack starts, the held abilities go on, then the timers
# of the players (their cooldowns and their super too), the marks on the enemies, the things
# the abilities left in the world, the mana of the players (the regen and the slots they
# cannot pay, weapons:ability/mana/tick) and what the abilities do every tick (weapons:ability/each/tick;
# module weapons:abilities, docs/spells). A projectile that caught fire in a wall of flames
# (weapons.kindled) shows it. What a node of a skill tree adds to the Spell Range of a player
# (weapons.range_more, percent) lasts a tick: it is 0 again here, and a node that still gives
# it adds it again in its each_tick hook.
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
