execute anchored eyes positioned ^ ^ ^ anchored feet run function weapons:move/area/single_3
scoreboard players set #s.factor weapons.calc 1000
scoreboard players set #s.push weapons.calc 0
function weapons:combat/strike
execute anchored eyes positioned ^ ^-0.3 ^0.5 unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/8
playsound minecraft:entity.player.attack.weak player @a ~ ~ ~ 0.6 1.8
execute if score @s weapons.a.double matches 1.. run function weapons:ability/acies/shadow_double/flurry_stab
