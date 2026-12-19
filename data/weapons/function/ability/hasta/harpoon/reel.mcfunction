tag @e[tag=weapons.hooked] add weapons.arc_end
scoreboard players set #arc weapons.calc 48
execute facing entity @e[tag=weapons.arc_end, limit=1] feet positioned ~ ~1 ~ run function weapons:ability/arc/nature
tag @e[tag=weapons.arc_end] remove weapons.arc_end
execute if predicate weapons:sneaking run return run function weapons:ability/hasta/harpoon/drag
tp @s ~ ~ ~ facing entity @e[tag=weapons.hooked, limit=1] eyes
scoreboard players set #launch weapons.calc 147
execute if entity @e[tag=weapons.hooked, distance=5.5..] run scoreboard players set #launch weapons.calc 148
execute if entity @e[tag=weapons.hooked, distance=9.5..] run scoreboard players set #launch weapons.calc 149
function weapons:ability/launch
playsound minecraft:item.trident.riptide_2 player @a ~ ~ ~ 0.7 1.2
