execute unless function weapons:ability/front run return 0
scoreboard players set #damage weapons.calc 0
scoreboard players set @s weapons.a.riposte 0
scoreboard players operation #owner weapons.calc = @s weapons.pid
execute as @e[type=minecraft:item_display, tag=weapons.parry] if score @s weapons.vfx.owner = #owner weapons.calc run kill @s
execute on attacker if entity @s[distance=..4, type=!#weapons:not_target, type=!player] run tag @s add weapons.target
scoreboard players set #force_crit weapons.calc 1
execute facing entity @e[tag=weapons.target, limit=1] feet run function weapons:ability/acies/riposte/parry/nested_execute_0
execute rotated ~ 0 positioned ^ ^1.3 ^1 unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/12
execute at @e[tag=weapons.struck] positioned ~ ~1 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/13
playsound minecraft:item.shield.block player @a ~ ~ ~ 0.9 1.2
execute at @e[tag=weapons.struck, sort=nearest, limit=1] run function weapons:impact/hit/4
function weapons:move/defaults
scoreboard players set #cool weapons.calc 0
function weapons:move/start/acies_riposte
