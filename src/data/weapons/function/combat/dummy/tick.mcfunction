# As a training dummy, at its position, every tick: a new one starts counting; one that can
# still take items is stripped (weapons:combat/dummy/strip); and it has its click box.
# The click box: the game gives a right click aimed at an armor stand to the armor stand, never
# to the item held, so a weapon would not attack a dummy within reach. An interaction entity
# around the dummy takes the click instead and counts it as a use of the item
# (weapons:combat/dummy/box).
execute unless score @s weapons.dummy.total matches -2147483648.. run function weapons:combat/dummy/setup
execute unless entity @s[tag=weapons.dummy.bare] run function weapons:combat/dummy/strip
execute unless entity @e[type=minecraft:interaction, tag=weapons.dummy.click, distance=..0.6] summon minecraft:interaction run function weapons:combat/dummy/new_box
