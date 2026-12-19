scoreboard players set #t.kind weapons.calc 54
scoreboard players set #t.life weapons.calc 200
scoreboard players operation #t.owner weapons.calc = @s weapons.pid
execute summon minecraft:item_display run function weapons:ability/thing/make/54
playsound minecraft:block.wood.break player @a ~ ~ ~ 0.7 0.9
