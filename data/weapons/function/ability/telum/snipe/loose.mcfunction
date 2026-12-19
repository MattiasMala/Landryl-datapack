function weapons:combat/payload
scoreboard players set #p.arrow weapons.calc 1
scoreboard players operation #s.factor weapons.calc = @s weapons.a.longshot_held
execute if score #s.factor weapons.calc matches 61.. run scoreboard players set #s.factor weapons.calc 60
scoreboard players set #t weapons.calc 5000
scoreboard players operation #s.factor weapons.calc *= #t weapons.calc
scoreboard players set #t weapons.calc 60
scoreboard players operation #s.factor weapons.calc /= #t weapons.calc
scoreboard players add #s.factor weapons.calc 1000
function weapons:move/scale
scoreboard players set #p.speed weapons.calc 8
scoreboard players set #p.life weapons.calc 20
scoreboard players set #p.phase weapons.calc 1
scoreboard players set #p.event weapons.calc 11
function weapons:ability/range/flight
function weapons:ability/homing
execute anchored eyes positioned ^ ^ ^0.3 rotated ~ ~ summon minecraft:item_display run function weapons:ability/shot/314
execute anchored eyes positioned ^ ^ ^1.5 run function weapons:ability/telum/snipe/loose/nested_execute_0
playsound minecraft:item.crossbow.shoot player @a ~ ~ ~ 1 0.5
playsound minecraft:entity.firework_rocket.blast_far player @a ~ ~ ~ 0.8 0.8
function weapons:impact/hit/40
