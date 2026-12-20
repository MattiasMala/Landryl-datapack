execute unless score #s.count weapons.calc matches 1.. run return 0
tag @e[tag=weapons.struck] add weapons.target
scoreboard players set #s.factor weapons.calc 600
scoreboard players set #s.push weapons.calc 0
function weapons:combat/strike
scoreboard players set #delta weapons.calc 40
scoreboard players operation #delta weapons.calc *= #s.count weapons.calc
function weapons:ability/efficiency/own/delta
function weapons:health/heal
execute at @e[tag=weapons.struck] unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/110
execute positioned ~ ~1 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/94
playsound minecraft:entity.lightning_bolt.impact player @a ~ ~ ~ 0.3 1.8
execute at @e[tag=weapons.struck, sort=nearest, limit=1] run function weapons:impact/hit/19
