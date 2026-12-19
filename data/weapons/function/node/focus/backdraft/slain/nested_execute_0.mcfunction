scoreboard players set #t.kind weapons.calc 18
scoreboard players set #t.life weapons.calc 1
scoreboard players operation #t.owner weapons.calc = @s weapons.pid
execute summon minecraft:item_display run function weapons:ability/thing/make/18
