scoreboard players set #t.kind weapons.calc 22
scoreboard players set #t.life weapons.calc 120
function weapons:ability/duration/life
scoreboard players operation #t.owner weapons.calc = @s weapons.pid
execute summon minecraft:item_display run function weapons:ability/thing/make/22
playsound minecraft:block.beacon.activate player @a ~ ~ ~ 0.5 1.8
