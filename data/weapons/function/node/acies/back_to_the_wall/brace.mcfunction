scoreboard players set @s weapons.a.back_to_the_wall_on 1
attribute @s minecraft:knockback_resistance modifier add weapons:back_to_the_wall 1 add_value
execute rotated ~ 0 positioned ^ ^1.2 ^-0.6 unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/59
