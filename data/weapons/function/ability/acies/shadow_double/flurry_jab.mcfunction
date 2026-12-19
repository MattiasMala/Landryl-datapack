function weapons:ability/acies/shadow_double/stab_hit
execute anchored eyes positioned ^ ^-0.3 ^0.5 unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/41
playsound minecraft:entity.player.attack.weak player @a ~ ~ ~ 0.6 1.8
