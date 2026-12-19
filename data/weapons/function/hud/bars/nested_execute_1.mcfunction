scoreboard players operation #hud weapons.calc = @s weapons.mana
scoreboard players set #t weapons.calc 80
scoreboard players operation #hud weapons.calc *= #t weapons.calc
scoreboard players operation #t weapons.calc = @s weapons.mana_max
scoreboard players operation #hud weapons.calc /= #t weapons.calc
scoreboard players set #t weapons.calc 1000
scoreboard players operation #hud weapons.calc /= #t weapons.calc
