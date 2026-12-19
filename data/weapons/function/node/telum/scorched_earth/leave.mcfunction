scoreboard players set #t.kind weapons.calc 53
scoreboard players set #t.life weapons.calc 80
function weapons:ability/duration/life
scoreboard players operation #t.owner weapons.calc = @s weapons.pid
execute summon minecraft:item_display run function weapons:ability/thing/make/53
playsound minecraft:item.firecharge.use player @a ~ ~ ~ 0.8 0.9
