scoreboard players operation #back weapons.calc = #damage weapons.calc
scoreboard players set #t weapons.calc 600
scoreboard players operation #back weapons.calc *= #t weapons.calc
scoreboard players set #t weapons.calc 400
scoreboard players operation #back weapons.calc /= #t weapons.calc
scoreboard players set #t weapons.calc 500
scoreboard players operation #back weapons.calc *= #t weapons.calc
scoreboard players operation #back weapons.calc /= #thousand weapons.calc
execute unless score #back weapons.calc matches 1.. run return 0
execute on attacker if entity @s[type=!player, type=!#weapons:not_target, tag=!weapons.thing] run tag @s add weapons.target
tag @e[type=minecraft:armor_stand, tag=weapons.target, tag=!weapons.dummy] remove weapons.target
execute unless entity @e[tag=weapons.target] run return 0
scoreboard players operation #s.add weapons.calc = #back weapons.calc
scoreboard players set #s.factor weapons.calc 0
scoreboard players set #s.push weapons.calc 0
function weapons:combat/strike
execute at @e[tag=weapons.struck, limit=1] positioned ~ ~1 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/57
playsound minecraft:item.shield.block player @a ~ ~ ~ 0.6 1.6
