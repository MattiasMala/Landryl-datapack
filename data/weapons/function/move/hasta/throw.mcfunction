scoreboard players set #main weapons.calc 1
function weapons:combat/payload
scoreboard players operation #s.factor weapons.calc = @s weapons.m.factor
function weapons:move/scale
scoreboard players set #p.life weapons.calc 10
execute anchored eyes positioned ^ ^ ^0.3 summon minecraft:marker run function weapons:move/hasta/thrown
playsound minecraft:item.trident.throw player @a ~ ~ ~ 0.9 1
scoreboard players set @s weapons.charge 0
function weapons:move/defaults
function weapons:move/start/hasta_flight
