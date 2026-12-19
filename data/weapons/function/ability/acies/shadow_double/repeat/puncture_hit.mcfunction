execute as @e[tag=weapons.mirroring, limit=1] run function weapons:ability/acies/shadow_double/repeat/puncture_hit/nested_execute_0
execute anchored eyes positioned ^ ^ ^ anchored feet run function weapons:move/area/single_3
scoreboard players set #force_crit weapons.calc 1
scoreboard players set #s.factor weapons.calc 720
scoreboard players set #s.push weapons.calc 0
function weapons:combat/strike
execute anchored eyes positioned ^-0.15 ^-0.25 ^0.4 unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/29
execute at @e[tag=weapons.struck] positioned ~ ~1 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/30
playsound minecraft:entity.player.attack.crit player @a ~ ~ ~ 0.9 1.2
execute at @e[tag=weapons.struck, sort=nearest, limit=1] run function weapons:impact/hit/1
