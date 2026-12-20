tag @s remove weapons.wild_ally
tag @s remove weapons.pet
tag @s remove weapons.companion
effect clear @s minecraft:resistance
attribute @s minecraft:movement_speed modifier remove weapons:wild_still
function weapons:node/telum/thick_fur/shed
execute positioned ~ ~0.4 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/287
scoreboard players operation #wild.owner weapons.calc = @s weapons.t.owner
scoreboard players set #wild.pack weapons.calc 0
execute as @e[tag=weapons.wild_ally] if score @s weapons.t.owner = #wild.owner weapons.calc run scoreboard players set #wild.pack weapons.calc 1
execute if score #wild.pack weapons.calc matches 1 run return 0
execute as @e[tag=weapons.wild_quarry] if score @s weapons.a.wild_quarry = #wild.owner weapons.calc at @s run function weapons:node/telum/wild_call/unmark
