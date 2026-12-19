scoreboard players set #slam.claimed weapons.calc 1
scoreboard players set #t.kind weapons.calc 27
scoreboard players set #t.life weapons.calc 10
scoreboard players operation #t.owner weapons.calc = @s weapons.pid
execute summon minecraft:marker run function weapons:ability/thing/make/27
execute positioned ~ ~0.08 ~ run function weapons:node/gravis/tectonic_shift/take/nested_execute_0
