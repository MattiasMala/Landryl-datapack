scoreboard players operation @e[tag=weapons.target] weapons.a.rushed = #me weapons.calc
scoreboard players set #s.factor weapons.calc 1300
scoreboard players set #s.push weapons.calc 0
function weapons:combat/strike
execute at @e[tag=weapons.struck] positioned ~ ~1 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/184
playsound minecraft:entity.goat.ram_impact player @a ~ ~ ~ 0.9 0.8
execute at @e[tag=weapons.struck, sort=nearest, limit=1] run function weapons:impact/hit/49
