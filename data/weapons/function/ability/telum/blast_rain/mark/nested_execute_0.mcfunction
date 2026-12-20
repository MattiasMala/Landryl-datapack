scoreboard players set #t.kind weapons.calc 51
scoreboard players set #t.life weapons.calc 82
scoreboard players operation #t.owner weapons.calc = @s weapons.pid
execute summon minecraft:marker run function weapons:ability/thing/make/51
execute positioned ~ ~0.08 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/324
playsound minecraft:entity.firework_rocket.launch player @a ~ ~ ~ 1 0.6
