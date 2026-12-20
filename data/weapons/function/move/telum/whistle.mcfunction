scoreboard players set #main weapons.calc 1
function weapons:combat/payload
scoreboard players set #p.damage weapons.calc 0
scoreboard players set #p.gravity weapons.calc 3
scoreboard players set #p.event weapons.calc 15
scoreboard players set #p.trail weapons.calc 4
execute anchored eyes positioned ^ ^ ^0.3 rotated ~ ~ summon minecraft:marker run function weapons:combat/projectile/new
playsound minecraft:entity.arrow.shoot player @a ~ ~ ~ 0.8 1.7
playsound minecraft:block.note_block.flute player @a ~ ~ ~ 0.6 1.6
