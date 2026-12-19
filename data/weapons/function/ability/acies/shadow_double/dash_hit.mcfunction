scoreboard players set @s weapons.a.double_acting 1
scoreboard players set #s.factor weapons.calc 480
scoreboard players set #s.push weapons.calc 0
function weapons:combat/strike
scoreboard players set @s weapons.a.double_acting 0
execute at @e[tag=weapons.struck] positioned ~ ~1 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/32
playsound minecraft:entity.player.attack.sweep player @a ~ ~ ~ 0.6 1.7
execute at @e[tag=weapons.struck, sort=nearest, limit=1] run function weapons:impact/hit/2
