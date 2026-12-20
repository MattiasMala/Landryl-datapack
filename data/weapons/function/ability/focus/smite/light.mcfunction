execute unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/87
execute positioned ~ ~0.08 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/88
function weapons:node/focus/lantern/light
function weapons:node/focus/luminary/giving
function weapons:ability/efficiency
tag @s add weapons.self
tag @a[distance=..16.0, gamemode=!spectator, tag=!weapons.self] add weapons.in_reach
tag @e[distance=..16.0, tag=weapons.companion] add weapons.in_reach
function weapons:ability/range/caster
execute if score #range weapons.calc matches 100 run tag @e[tag=weapons.in_reach, distance=..8] add weapons.ranged
execute unless score #range weapons.calc matches 100 run function weapons:ability/focus/smite/light/nested_execute_0
tag @e[tag=weapons.in_reach] remove weapons.in_reach
tag @e[tag=weapons.ranged] add weapons.ally
tag @e[tag=weapons.ranged] remove weapons.ranged
tag @e[tag=weapons.ally] add weapons.sighting
execute positioned ~ ~1 ~ if predicate weapons:free as @e[tag=weapons.sighting] run function weapons:terrain/sight/thin/check
execute as @e[tag=weapons.sighting] run function weapons:terrain/sight/thin/check
tag @e[tag=weapons.unseen] remove weapons.ally
tag @e[tag=weapons.unseen] remove weapons.unseen
tag @s remove weapons.self
execute as @e[tag=weapons.ally, sort=nearest, limit=1] at @s run function weapons:ability/focus/smite/light/nested_execute_1
tag @e[tag=weapons.ally] remove weapons.ally
function weapons:node/focus/luminary/given
playsound minecraft:entity.lightning_bolt.impact player @a ~ ~ ~ 0.6 1.8
function weapons:impact/hit/17
