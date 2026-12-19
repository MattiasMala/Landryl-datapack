tag @s add weapons.wild_ally
tag @s add weapons.pet
tag @s add weapons.companion
scoreboard players operation @s weapons.t.owner = #mark.by weapons.calc
scoreboard players set @s weapons.a.wild_bite 0
scoreboard players set @s weapons.a.wild 400
scoreboard players operation @s weapons.a.wild.by = #mark.by weapons.calc
tag @s add weapons.marked
effect give @s minecraft:resistance infinite 255 true
attribute @s minecraft:movement_speed modifier add weapons:wild_still -1 add_multiplied_total
execute if entity @s[type=minecraft:fox] run data merge entity @s {Sleeping: 0b, Sitting: 0b}
execute if entity @s[type=minecraft:wolf] run data remove entity @s angry_at
function weapons:node/telum/thick_fur/pet
execute positioned ~ ~0.4 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/281
