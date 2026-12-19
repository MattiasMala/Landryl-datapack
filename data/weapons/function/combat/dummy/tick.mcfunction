execute unless score @s weapons.dummy.total matches -2147483648.. run function weapons:combat/dummy/setup
execute unless entity @s[tag=weapons.dummy.bare] run function weapons:combat/dummy/strip
execute unless entity @e[type=minecraft:interaction, tag=weapons.dummy.click, distance=..0.6] summon minecraft:interaction run function weapons:combat/dummy/new_box
