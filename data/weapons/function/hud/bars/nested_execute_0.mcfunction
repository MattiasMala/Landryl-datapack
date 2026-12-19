scoreboard players operation #hud weapons.calc = @s weapons.hp
scoreboard players set #t weapons.calc 80
scoreboard players operation #hud weapons.calc *= #t weapons.calc
scoreboard players operation #t weapons.calc = @s weapons.max_hp
scoreboard players operation #hud weapons.calc /= #t weapons.calc
execute if score #hud weapons.calc matches ..0 run scoreboard players set #hud weapons.calc 1
