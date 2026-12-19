scoreboard players set #t.kind weapons.calc 44
scoreboard players set #t.life weapons.calc 14
scoreboard players operation #t.owner weapons.calc = @s weapons.pid
execute summon minecraft:marker run function weapons:ability/thing/make/44
