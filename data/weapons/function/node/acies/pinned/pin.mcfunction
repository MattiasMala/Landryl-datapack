scoreboard players set @s weapons.a.pinned_probe 0
scoreboard players set @s weapons.a.pinned_hold 20
scoreboard players operation @s weapons.a.pinned_hold.by = #pin.by weapons.calc
scoreboard players set @s weapons.a.pinned_crit 60
scoreboard players operation @s weapons.a.pinned_crit.by = #pin.by weapons.calc
tag @s add weapons.marked
effect give @s minecraft:slowness 1 6 true
execute positioned ~ ~0.8 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/50
playsound minecraft:block.anvil.place player @a ~ ~ ~ 0.4 1.8
