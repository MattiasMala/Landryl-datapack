execute unless score @s weapons.node.acies.dark_pool matches 1.. run return 0
execute unless score @s weapons.attack matches 3 run return 0
scoreboard players set #t.kind weapons.calc 8
scoreboard players set #t.life weapons.calc 80
function weapons:ability/duration/life
scoreboard players operation #t.owner weapons.calc = @s weapons.pid
execute summon minecraft:item_display run function weapons:ability/thing/make/8
playsound minecraft:block.sculk.spread player @a ~ ~ ~ 0.7 0.8
