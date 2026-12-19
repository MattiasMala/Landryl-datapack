scoreboard players set @s weapons.a.unbreakable 160
scoreboard players set @s weapons.a.spared 0
attribute @s minecraft:knockback_resistance modifier remove weapons:unbreakable
attribute @s minecraft:knockback_resistance modifier add weapons:unbreakable 1 add_value
scoreboard players operation #owner weapons.calc = @s weapons.pid
execute as @e[type=minecraft:item_display, tag=weapons.unbreakable] if score @s weapons.vfx.owner = #owner weapons.calc run kill @s
scoreboard players operation #vfx.owner weapons.calc = @s weapons.pid
execute unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/201
execute positioned ~ ~0.08 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/202
playsound minecraft:block.anvil.land player @a ~ ~ ~ 0.6 0.6
function weapons:impact/hit/34
