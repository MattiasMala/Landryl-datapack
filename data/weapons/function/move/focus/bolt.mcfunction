function weapons:move/focus/load
scoreboard players set #p.trail weapons.calc 1
execute anchored eyes positioned ^ ^ ^0.3 rotated ~ ~ summon minecraft:marker run function weapons:combat/projectile/new
playsound minecraft:entity.evoker.cast_spell player @a ~ ~ ~ 0.6 1.8
