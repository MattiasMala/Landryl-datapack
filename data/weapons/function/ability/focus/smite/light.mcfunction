execute unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/81
execute positioned ~ ~0.08 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/82
function weapons:node/focus/lantern/light
function weapons:node/focus/luminary/giving
function weapons:ability/efficiency
tag @s add weapons.self
tag @a[distance=..8, gamemode=!spectator, tag=!weapons.self] add weapons.ally
tag @e[distance=..8, tag=weapons.companion] add weapons.ally
tag @s remove weapons.self
execute as @e[tag=weapons.ally, sort=nearest, limit=1] at @s run function weapons:ability/focus/smite/light/nested_execute_0
tag @e[tag=weapons.ally] remove weapons.ally
function weapons:node/focus/luminary/given
playsound minecraft:entity.lightning_bolt.impact player @a ~ ~ ~ 0.6 1.8
function weapons:impact/hit/13
