scoreboard players operation @e[tag=weapons.target] weapons.a.herd_hit = #owner weapons.calc
function weapons:node/telum/pets
scoreboard players set #s.factor weapons.calc 3000
scoreboard players set #s.push weapons.calc 0
execute as @a[tag=weapons.master, limit=1] run function weapons:combat/strike
scoreboard players set #main weapons.calc 0
scoreboard players set #efficiency weapons.calc 100
execute as @a[tag=weapons.master, limit=1] run function weapons:ability/efficiency
execute rotated as @s as @e[tag=weapons.struck] run function weapons:ability/telum/stampede/trample/nested_execute_0
execute at @e[tag=weapons.struck] positioned ~ ~1 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/306
playsound minecraft:entity.wolf.growl player @a ~ ~ ~ 0.8 0.8
execute at @e[tag=weapons.struck, sort=nearest, limit=1] run function weapons:impact/hit/76
