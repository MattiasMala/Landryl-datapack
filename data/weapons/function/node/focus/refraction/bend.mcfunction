scoreboard players set #refraction.done weapons.calc 1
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
tag @e[tag=weapons.node.refraction.to] add weapons.target
tag @e[tag=weapons.node.refraction.to] add weapons.arc_end
scoreboard players set #arc weapons.calc 48
execute facing entity @e[tag=weapons.arc_end, limit=1] feet positioned ~ ~1 ~ run function weapons:ability/arc/arcane
tag @e[tag=weapons.node.refraction.to] remove weapons.arc_end
tag @e[tag=weapons.node.refraction.to] remove weapons.node.refraction.to
execute unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/85
scoreboard players operation #s.factor weapons.calc = @s weapons.m.factor
scoreboard players set #s.push weapons.calc 0
scoreboard players set #main weapons.calc 1
function weapons:combat/strike
playsound minecraft:block.amethyst_block.chime player @a ~ ~ ~ 0.7 1.4
return 1
