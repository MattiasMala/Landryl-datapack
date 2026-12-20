execute unless block ~ ~ ~ #weapons:refracting run return 0
scoreboard players operation #refraction.owner weapons.calc = @s weapons.p.owner
scoreboard players set #refraction.on weapons.calc 0
execute as @a if score @s weapons.pid = #refraction.owner weapons.calc if score @s weapons.node.focus.refraction matches 1.. if score @s weapons.attack matches 1 run scoreboard players set #refraction.on weapons.calc 1
execute unless score #refraction.on weapons.calc matches 1 run return 0
tag @e[distance=..12, type=!#weapons:not_target, type=!player, tag=!weapons.thing, tag=!weapons.companion, tag=!weapons.nothing] add weapons.near
tag @e[type=minecraft:armor_stand, tag=weapons.near, tag=!weapons.dummy] remove weapons.near
tag @e[tag=weapons.near] add weapons.sighting
execute positioned ~ ~1 ~ if predicate weapons:free as @e[tag=weapons.sighting] run function weapons:terrain/sight/weapons/refracting/check
execute as @e[tag=weapons.sighting] run function weapons:terrain/sight/weapons/refracting/check
tag @e[tag=weapons.unseen] remove weapons.near
tag @e[tag=weapons.unseen] remove weapons.unseen
tag @e[tag=weapons.near, sort=nearest, limit=1] add weapons.node.refraction.to
tag @e[tag=weapons.near] remove weapons.near
execute unless entity @e[tag=weapons.node.refraction.to] run return 0
tag @s remove weapons.node.refraction
execute as @e[tag=weapons.node.refraction.to, limit=1] run function weapons:node/focus/refraction/sight
scoreboard players operation @s weapons.p.home = #refraction.eid weapons.calc
execute positioned ^ ^ ^-0.5 facing entity @e[tag=weapons.node.refraction.to, limit=1] eyes run tp @s ~ ~ ~ ~ ~
tag @e[tag=weapons.node.refraction.to] remove weapons.node.refraction.to
execute unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/115
playsound minecraft:block.amethyst_block.chime player @a ~ ~ ~ 0.5 1.8
return 1
