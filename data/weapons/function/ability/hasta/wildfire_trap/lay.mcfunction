scoreboard players set #t.kind weapons.calc 30
scoreboard players set #t.life weapons.calc 600
function weapons:ability/duration/life
scoreboard players operation #t.owner weapons.calc = @s weapons.pid
execute summon minecraft:item_display run function weapons:ability/thing/make/30
playsound minecraft:block.chain.place player @a ~ ~ ~ 0.8 0.8
