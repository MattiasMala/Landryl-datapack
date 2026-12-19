scoreboard players set #t.kind weapons.calc 41
scoreboard players set #t.life weapons.calc 200
function weapons:ability/duration/life
scoreboard players operation #t.owner weapons.calc = @s weapons.pid
execute summon minecraft:item_display run function weapons:ability/thing/make/41
scoreboard players remove @s weapons.a.souls 1
execute if score @s weapons.a.souls matches 6.. run function weapons:node/hasta/soul_lantern/drop
