scoreboard players set #t.kind weapons.calc 51
scoreboard players set #t.life weapons.calc 80
function weapons:ability/duration/life
scoreboard players operation #t.owner weapons.calc = @s weapons.pid
execute summon minecraft:item_display run function weapons:ability/thing/make/51
playsound minecraft:entity.firework_rocket.launch player @a ~ ~ ~ 1 0.6
