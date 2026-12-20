execute as @a unless score @s weapons.pid matches 1.. run function weapons:combat/player/new_pid
scoreboard players remove @a[scores={weapons.cooldown=1..}] weapons.cooldown 1
scoreboard players remove @a[scores={weapons.busy=1..}] weapons.busy 1
scoreboard players remove @a[scores={weapons.guarding=1..}] weapons.guarding 1
execute as @e[type=minecraft:item_display, tag=weapons.vfx] at @s run function weapons:vfx/tick
execute as @e[type=minecraft:interaction, tag=weapons.dummy.click] at @s run function weapons:combat/dummy/box
execute as @e[type=minecraft:armor_stand, tag=weapons.dummy] at @s run function weapons:combat/dummy/tick
scoreboard players set @a[scores={weapons.use=1..}] weapons.holding 5
scoreboard players set @a[scores={weapons.use=1..}] weapons.use 0
scoreboard players remove @a[scores={weapons.holding=1..}] weapons.holding 1
scoreboard players add @a[scores={weapons.holding=1..}] weapons.held_for 1
scoreboard players set @a[scores={weapons.holding=..0}] weapons.held_for 0
function weapons:ability/tick
execute as @a[scores={weapons.holding=1..}, gamemode=!spectator] at @s run function weapons:combat/attack
execute as @a[scores={weapons.move=0, weapons.linger=1..}] at @s run function weapons:move/linger
execute as @a[scores={weapons.move=1..}] at @s run function weapons:move/tick
scoreboard players remove @e[type=minecraft:item_display, tag=weapons.display] weapons.life 1
kill @e[type=minecraft:item_display, tag=weapons.display, scores={weapons.life=..0}]
execute as @a unless score @s weapons.move matches 1.. unless score @s weapons.linger matches 1.. if items entity @s weapon.mainhand *[minecraft:custom_model_data, minecraft:custom_data~{weapon: {}}] run item modify entity @s weapon.mainhand weapons:move/show
execute as @e[type=minecraft:mannequin, scores={weapons.body_t=1..}] at @s run function weapons:move/image/pass
scoreboard players add @a[scores={weapons.combo=1..}] weapons.combo_idle 1
execute as @a[scores={weapons.combo_idle=60..}] run function weapons:move/idle
execute as @a[scores={weapons.attack=5}] if score @s weapons.node.gravis.planted_feet matches 1.. run function weapons:move/gravis/feet
execute as @e[type=#weapons:projectile, tag=weapons.projectile] at @s run function weapons:combat/projectile/tick
function weapons:impact/tick
execute if score #damage_look.made weapons.calc matches 1 run function weapons:vfx/limit
execute as @a at @s if entity @e[type=armor_stand, tag=weapons.dummy, distance=..32] run function weapons:combat/dummy/look
