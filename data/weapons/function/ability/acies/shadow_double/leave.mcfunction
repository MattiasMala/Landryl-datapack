scoreboard players operation #owner weapons.calc = @s weapons.pid
execute as @e[type=minecraft:mannequin, tag=weapons.double] if score @s weapons.t.owner = #owner weapons.calc at @s run function weapons:ability/acies/shadow_double/gone
execute as @e[type=minecraft:mannequin, tag=weapons.double] if score @s weapons.t.owner = #owner weapons.calc run function weapons:ability/thing/remove
scoreboard players set #t.kind weapons.calc 1
scoreboard players set #t.life weapons.calc 120
function weapons:ability/duration/life
scoreboard players operation #t.owner weapons.calc = @s weapons.pid
execute summon minecraft:mannequin run function weapons:ability/thing/make/1
scoreboard players operation @s weapons.a.double = #t.life weapons.calc
execute positioned ~ ~1 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/17
playsound minecraft:entity.illusioner.mirror_move player @a ~ ~ ~ 0.8 0.9
function weapons:impact/hit/6
