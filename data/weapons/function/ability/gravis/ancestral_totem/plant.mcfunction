scoreboard players set #t.kind weapons.calc 23
scoreboard players set #t.life weapons.calc 240
function weapons:ability/duration/life
scoreboard players operation #t.owner weapons.calc = @s weapons.pid
execute summon minecraft:item_display run function weapons:ability/thing/make/23
playsound minecraft:block.wood.place player @a ~ ~ ~ 1 0.6
