scoreboard players set #t.kind weapons.calc 45
scoreboard players set #t.life weapons.calc 600
function weapons:ability/duration/life
scoreboard players operation #t.owner weapons.calc = @s weapons.pid
execute summon minecraft:wolf run function weapons:ability/thing/make/45
