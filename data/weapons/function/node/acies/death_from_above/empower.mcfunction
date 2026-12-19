execute unless score @s weapons.attack matches 3 run return 0
execute if entity @s[predicate=weapons:on_ground] run return 0
scoreboard players operation #dfa weapons.calc = @s weapons.a.death_from_above_peak
scoreboard players operation #dfa weapons.calc -= @s weapons.a.death_from_above_y
execute unless score #dfa weapons.calc matches 1.. run return 0
scoreboard players set #t weapons.calc 150
scoreboard players operation #dfa weapons.calc *= #t weapons.calc
execute if score #dfa weapons.calc matches 1501.. run scoreboard players set #dfa weapons.calc 1500
scoreboard players add #dfa weapons.calc 1000
scoreboard players operation #s.factor weapons.calc *= #dfa weapons.calc
scoreboard players operation #s.factor weapons.calc /= #thousand weapons.calc
scoreboard players set @s weapons.a.death_from_above_safe 100
execute unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/52
