function weapons:ability/acies/shadow_double/stab_hit
execute at @e[tag=weapons.struck] positioned ~ ~1 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/49
playsound minecraft:entity.player.attack.crit player @a ~ ~ ~ 0.8 1.5
execute at @e[tag=weapons.struck, sort=nearest, limit=1] run function weapons:impact/hit/9
