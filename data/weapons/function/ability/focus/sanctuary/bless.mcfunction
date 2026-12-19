scoreboard players set #t.kind weapons.calc 14
scoreboard players set #t.life weapons.calc 160
function weapons:ability/duration/life
scoreboard players operation #t.owner weapons.calc = @s weapons.pid
execute summon minecraft:item_display run function weapons:ability/thing/make/14
playsound minecraft:block.beacon.activate player @a ~ ~ ~ 0.8 1.6
