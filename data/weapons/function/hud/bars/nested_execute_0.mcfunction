scoreboard players operation #hud weapons.calc = @s weapons.hp
scoreboard players set #t weapons.calc 80
scoreboard players operation #hud weapons.calc *= #t weapons.calc
scoreboard players operation #t weapons.calc = @s weapons.max_hp
scoreboard players operation #hud weapons.calc /= #t weapons.calc
