function weapons:combat/payload
scoreboard players set #p.arrow weapons.calc 1
execute positioned ~ ~1.1 ~ facing entity @e[tag=weapons.quarry, limit=1] eyes positioned ^ ^ ^0.6 summon minecraft:item_display run function weapons:ability/shot/297
playsound minecraft:item.crossbow.shoot player @a ~ ~ ~ 0.8 0.9
function weapons:impact/hit/74
