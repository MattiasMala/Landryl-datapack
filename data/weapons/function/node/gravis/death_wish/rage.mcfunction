execute unless score @s weapons.attack matches 5 run return 0
scoreboard players operation #twice weapons.calc = @s weapons.hp
scoreboard players operation #twice weapons.calc += @s weapons.hp
execute unless score #twice weapons.calc < @s weapons.max_hp run return 0
scoreboard players set #t weapons.calc 1350
scoreboard players operation #p.damage weapons.calc *= #t weapons.calc
scoreboard players operation #p.damage weapons.calc /= #thousand weapons.calc
execute at @s positioned ~ ~1 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/224
