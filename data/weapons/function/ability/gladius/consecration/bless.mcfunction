scoreboard players set #t.kind weapons.calc 21
scoreboard players set #t.life weapons.calc 160
function weapons:ability/duration/life
scoreboard players operation #t.owner weapons.calc = @s weapons.pid
execute summon minecraft:item_display run function weapons:ability/thing/make/21
playsound minecraft:block.beacon.activate player @a ~ ~ ~ 0.7 1.4
function weapons:impact/hit/34
