execute unless score @s weapons.attack matches 6 run return 0
execute if score @s weapons.a.vaulting matches 1.. run return 0
scoreboard players set #vault weapons.calc 0
execute if score @s weapons.move matches 68 run scoreboard players set #vault weapons.calc 1
execute if score @s weapons.move matches 69 run scoreboard players set #vault weapons.calc 1
execute if score @s weapons.move matches 71 run scoreboard players set #vault weapons.calc 1
execute if score @s weapons.move matches 75 run scoreboard players set #vault weapons.calc 1
execute unless score #vault weapons.calc matches 1 run return 0
execute unless entity @s[predicate=weapons:sprinting] run return 0
execute unless entity @s[x_rotation=35..] run return 0
scoreboard players set #launch weapons.calc 93
function weapons:ability/launch/band
function weapons:ability/launch
scoreboard players set @s weapons.a.vaulting 30
execute positioned ~ ~0.1 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/279
playsound minecraft:item.trident.riptide_1 player @a ~ ~ ~ 0.7 1.3
