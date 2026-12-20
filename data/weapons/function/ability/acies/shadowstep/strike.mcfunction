execute unless entity @e[tag=weapons.target] run return 0
scoreboard players set #boost weapons.calc 1500
function weapons:ability/efficiency/boost
scoreboard players operation #s.factor weapons.calc *= #boost weapons.calc
scoreboard players operation #s.factor weapons.calc /= #thousand weapons.calc
scoreboard players set @s weapons.a.shadowstep 0
execute at @e[tag=weapons.target, limit=1] positioned ~ ~1 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/16
