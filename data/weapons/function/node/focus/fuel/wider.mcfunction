tag @e[distance=..16.0, type=!#weapons:not_target, type=!player, tag=!weapons.thing, tag=!weapons.companion] add weapons.in_reach
scoreboard players operation #t weapons.calc = @s weapons.a.fuel_wider
scoreboard players operation #t weapons.calc *= #thousand weapons.calc
scoreboard players operation #reach weapons.calc += #t weapons.calc
