scoreboard players set #t.kind weapons.calc 28
scoreboard players set #t.life weapons.calc 20
scoreboard players operation #t.owner weapons.calc = @s weapons.pid
execute summon minecraft:marker run function weapons:ability/thing/make/28
