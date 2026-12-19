scoreboard players set #t.kind weapons.calc 6
scoreboard players set #t.life weapons.calc 160
scoreboard players operation #t.owner weapons.calc = @s weapons.pid
execute summon minecraft:item_display run function weapons:ability/thing/make/6
playsound minecraft:entity.item.pickup player @a ~ ~ ~ 0.5 0.8
