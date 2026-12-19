scoreboard players set @s weapons.a.wrath 200
scoreboard players operation #owner weapons.calc = @s weapons.pid
execute as @e[type=minecraft:item_display, tag=weapons.wrath] if score @s weapons.vfx.owner = #owner weapons.calc run kill @s
scoreboard players operation #vfx.owner weapons.calc = @s weapons.pid
execute unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/141
execute unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/142
playsound minecraft:block.beacon.activate player @a ~ ~ ~ 1 1.4
function weapons:impact/hit/18
