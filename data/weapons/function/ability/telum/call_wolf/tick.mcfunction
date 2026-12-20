execute if score @s weapons.t.b matches 1.. run scoreboard players remove @s weapons.t.b 1
execute if score @s weapons.t.b matches 1.. run return 0
execute on target if entity @s[distance=..2.5, type=!player, type=!#weapons:not_target, tag=!weapons.companion] run tag @s add weapons.target
execute unless entity @e[tag=weapons.target] run return 0
scoreboard players set @s weapons.t.b 20
function weapons:node/telum/pets
scoreboard players set #s.factor weapons.calc 500
scoreboard players set #s.push weapons.calc 0
execute as @a[tag=weapons.master, limit=1] run function weapons:combat/strike
scoreboard players set #main weapons.calc 0
execute at @e[tag=weapons.struck] positioned ~ ~0.8 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/306
