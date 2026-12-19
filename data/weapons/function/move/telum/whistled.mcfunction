scoreboard players operation #owner weapons.calc = @s weapons.pid
execute as @e[tag=weapons.thing, tag=weapons.lure] if score @s weapons.t.owner = #owner weapons.calc run tag @s add weapons.own
execute as @e[tag=weapons.own] run function weapons:ability/thing/remove
scoreboard players set #t.kind weapons.calc 55
scoreboard players set #t.life weapons.calc 100
function weapons:ability/duration/life
scoreboard players operation #t.owner weapons.calc = @s weapons.pid
execute summon minecraft:mannequin run function weapons:ability/thing/make/55
playsound minecraft:block.note_block.flute player @a ~ ~ ~ 2 2
