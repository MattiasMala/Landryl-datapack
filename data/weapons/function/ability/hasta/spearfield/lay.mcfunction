scoreboard players set #t.kind weapons.calc 32
scoreboard players set #t.life weapons.calc 160
function weapons:ability/duration/life
scoreboard players operation #t.owner weapons.calc = @s weapons.pid
execute summon minecraft:item_display run function weapons:ability/thing/make/32
function weapons:impact/hit/9
execute positioned ~ ~ ~ run function weapons:ability/hasta/spearfield/lay/nested_execute_0
execute positioned ~1.2 ~ ~0.4 run function weapons:ability/hasta/spearfield/lay/nested_execute_1
execute positioned ~-1.2 ~ ~-0.4 run function weapons:ability/hasta/spearfield/lay/nested_execute_2
execute positioned ~0.4 ~ ~-1.2 run function weapons:ability/hasta/spearfield/lay/nested_execute_3
execute positioned ~-0.4 ~ ~1.2 run function weapons:ability/hasta/spearfield/lay/nested_execute_4
