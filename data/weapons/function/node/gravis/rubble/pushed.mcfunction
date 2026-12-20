execute unless score #p.knockback weapons.calc matches 1.. run return 0
execute if score #rubble.quiet weapons.calc matches 1 run return 0
scoreboard players set #rubble.go weapons.calc 0
execute as @a[tag=weapons.owner, limit=1] run function weapons:node/gravis/rubble/pusher
execute unless score #rubble.go weapons.calc matches 1 run return 0
scoreboard players set @s weapons.a.rubble_crash 1
scoreboard players operation @s weapons.a.rubble_crash.by = #mark.by weapons.calc
tag @s add weapons.marked
scoreboard players operation @s weapons.a.rubble_main = #p.main weapons.calc
