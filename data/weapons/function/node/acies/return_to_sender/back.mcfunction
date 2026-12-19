tag @s add weapons.return_to_sender
execute store result score #return.m weapons.calc run data get entity @s Motion[0] -1000
execute store result entity @s Motion[0] double 0.001 run scoreboard players get #return.m weapons.calc
execute store result score #return.m weapons.calc run data get entity @s Motion[1] -1000
execute store result entity @s Motion[1] double 0.001 run scoreboard players get #return.m weapons.calc
execute store result score #return.m weapons.calc run data get entity @s Motion[2] -1000
execute store result entity @s Motion[2] double 0.001 run scoreboard players get #return.m weapons.calc
data modify entity @s Owner set from entity @a[tag=weapons.return_to_sender.me, limit=1] UUID
execute unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/58
playsound minecraft:item.shield.block player @a ~ ~ ~ 0.6 1.8
