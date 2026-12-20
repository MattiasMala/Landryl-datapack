scoreboard players set @s weapons.t.b 1
rotate @s ~180 ~
scoreboard players operation #t weapons.calc = @s weapons.t.life
scoreboard players operation #t weapons.calc -= @s weapons.t.age
scoreboard players operation @s weapons.t.age = #t weapons.calc
scoreboard players operation #undertow.owner weapons.calc = @s weapons.t.owner
execute as @e[distance=..48, type=!#weapons:not_target, type=!player, tag=!weapons.thing] if score @s weapons.a.wave_hit = #undertow.owner weapons.calc run scoreboard players set @s weapons.a.wave_hit 0
execute positioned ~ ~0.1 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/296
function weapons:impact/hit/38
playsound minecraft:item.trident.riptide_1 player @a ~ ~ ~ 0.8 0.7
