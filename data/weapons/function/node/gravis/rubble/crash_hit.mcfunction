tag @e[tag=weapons.rubble_crashing] add weapons.target
scoreboard players set #rubble.quiet weapons.calc 1
scoreboard players set #s.factor weapons.calc 1000
scoreboard players set #s.push weapons.calc 0
function weapons:combat/strike
scoreboard players set #rubble.quiet weapons.calc 0
execute positioned ~ ~1 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/199
function weapons:impact/hit/24
