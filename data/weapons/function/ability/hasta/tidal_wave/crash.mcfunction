scoreboard players operation @e[tag=weapons.target] weapons.a.wave_hit = #owner weapons.calc
scoreboard players set #s.factor weapons.calc 2500
scoreboard players set #s.push weapons.calc 0
execute as @a[tag=weapons.master, limit=1] run function weapons:combat/strike
scoreboard players set #main weapons.calc 0
execute at @e[tag=weapons.struck] positioned ~ ~1 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/283
