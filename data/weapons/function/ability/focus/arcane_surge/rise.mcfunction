scoreboard players set @s weapons.a.surge 160
scoreboard players operation #owner weapons.calc = @s weapons.pid
execute as @e[type=minecraft:item_display, tag=weapons.surge] if score @s weapons.vfx.owner = #owner weapons.calc run kill @s
scoreboard players operation #vfx.owner weapons.calc = @s weapons.pid
execute unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/106
execute unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/107
playsound minecraft:block.beacon.power_select player @a ~ ~ ~ 1 1.4
playsound minecraft:entity.illusioner.cast_spell player @a ~ ~ ~ 1 1.2
function weapons:impact/hit/17
