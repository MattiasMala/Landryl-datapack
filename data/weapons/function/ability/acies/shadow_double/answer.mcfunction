execute as @e[tag=weapons.copying, limit=1] run function weapons:ability/acies/shadow_double/answer/nested_execute_0
scoreboard players set #force_crit weapons.calc 1
scoreboard players set @s weapons.a.double_acting 1
scoreboard players set #s.factor weapons.calc 1000
scoreboard players set #s.push weapons.calc 0
function weapons:combat/strike
scoreboard players set @s weapons.a.double_acting 0
execute rotated ~ 0 positioned ^ ^1.3 ^1 unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/37
execute at @e[tag=weapons.struck] positioned ~ ~1 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/38
playsound minecraft:item.shield.block player @a ~ ~ ~ 0.9 1.2
execute at @e[tag=weapons.struck, sort=nearest, limit=1] run function weapons:impact/hit/4
