scoreboard players set #t.kind weapons.calc 33
scoreboard players set #t.life weapons.calc 160
function weapons:ability/duration/life
scoreboard players operation #t.owner weapons.calc = @s weapons.pid
execute summon minecraft:item_display run function weapons:ability/thing/make/33
