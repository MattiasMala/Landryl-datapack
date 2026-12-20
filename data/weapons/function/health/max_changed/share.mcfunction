scoreboard players operation @s weapons.hp *= @s weapons.max_hp
scoreboard players operation #half weapons.calc = @s weapons.max_seen
scoreboard players set #t weapons.calc 2
scoreboard players operation #half weapons.calc /= #t weapons.calc
scoreboard players operation @s weapons.hp += #half weapons.calc
scoreboard players operation @s weapons.hp /= @s weapons.max_seen
