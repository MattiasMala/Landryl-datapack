tag @s add weapons.arc_end
scoreboard players set #arc weapons.calc 48
execute facing entity @e[tag=weapons.arc_end, limit=1] feet positioned ~ ~1 ~ run function weapons:ability/arc/gold
tag @s remove weapons.arc_end
execute facing entity @s feet rotated ~ 0 positioned as @s run function weapons:combat/hit
execute at @s positioned ~ ~1 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/295
