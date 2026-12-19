scoreboard players set #t weapons.calc 100
scoreboard players operation #t weapons.calc += @s weapons.id.spellDuration
execute if score #t weapons.calc matches ..49 run scoreboard players set #t weapons.calc 50
scoreboard players operation #t.life weapons.calc *= #t weapons.calc
scoreboard players operation #t.life weapons.calc /= #hundred weapons.calc
