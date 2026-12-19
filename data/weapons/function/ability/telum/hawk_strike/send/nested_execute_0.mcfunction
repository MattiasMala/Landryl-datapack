scoreboard players set #t.kind weapons.calc 46
scoreboard players set #t.life weapons.calc 60
scoreboard players operation #t.owner weapons.calc = @s weapons.pid
execute summon minecraft:item_display run function weapons:ability/thing/make/46
