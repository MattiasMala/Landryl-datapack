scoreboard players operation #me weapons.calc = @s weapons.pid
execute as @e[distance=..64, type=!#weapons:not_target, type=!player] if score @s weapons.a.night_used = #me weapons.calc run scoreboard players set @s weapons.a.night_used 0
scoreboard players set #t.kind weapons.calc 2
scoreboard players set #t.life weapons.calc 160
function weapons:ability/duration/life
scoreboard players operation #t.owner weapons.calc = @s weapons.pid
execute summon minecraft:mannequin run function weapons:ability/thing/make/2
scoreboard players set #t.kind weapons.calc 3
scoreboard players set #t.life weapons.calc 160
function weapons:ability/duration/life
scoreboard players operation #t.owner weapons.calc = @s weapons.pid
execute summon minecraft:item_display run function weapons:ability/thing/make/3
execute unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/27
playsound minecraft:entity.warden.emerge player @a ~ ~ ~ 0.5 1.6
function weapons:impact/hit/8
