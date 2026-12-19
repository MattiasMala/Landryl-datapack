scoreboard players set #t.kind weapons.calc 25
scoreboard players set #t.life weapons.calc 8
scoreboard players operation #t.owner weapons.calc = @s weapons.pid
execute summon minecraft:item_display run function weapons:ability/thing/make/25
playsound minecraft:entity.ravager.step player @a ~ ~ ~ 0.7 1.4
