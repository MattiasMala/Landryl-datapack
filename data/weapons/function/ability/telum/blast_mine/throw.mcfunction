function weapons:combat/payload
scoreboard players set #p.damage weapons.calc 0
scoreboard players set #p.gravity weapons.calc 7
scoreboard players set #p.speed weapons.calc 2
scoreboard players set #p.life weapons.calc 30
scoreboard players set #p.event weapons.calc 10
function weapons:ability/range/flight
execute anchored eyes positioned ^ ^ ^0.3 rotated ~ ~-10 summon minecraft:item_display run function weapons:ability/shot/316
playsound minecraft:entity.snowball.throw player @a ~ ~ ~ 0.8 0.6
