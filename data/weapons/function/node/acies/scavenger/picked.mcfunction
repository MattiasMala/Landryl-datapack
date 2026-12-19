scoreboard players set @a[tag=weapons.master, limit=1] weapons.a.scavenger_ready 1
playsound minecraft:entity.item.pickup player @a ~ ~ ~ 0.8 1.6
execute positioned ~ ~0.5 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/56
scoreboard players operation @s weapons.t.age = @s weapons.t.life
