scoreboard players add @s weapons.shake.step 1
scoreboard players operation #i.turn weapons.calc = @s weapons.shake.step
scoreboard players set #i.n weapons.calc 8
scoreboard players operation #i.turn weapons.calc %= #i.n weapons.calc
execute if score #i.turn weapons.calc matches 0 run scoreboard players set #i.x weapons.calc 100
execute if score #i.turn weapons.calc matches 0 run scoreboard players set #i.y weapons.calc 0
execute if score #i.turn weapons.calc matches 1 run scoreboard players set #i.x weapons.calc -74
execute if score #i.turn weapons.calc matches 1 run scoreboard players set #i.y weapons.calc 54
execute if score #i.turn weapons.calc matches 2 run scoreboard players set #i.x weapons.calc 9
execute if score #i.turn weapons.calc matches 2 run scoreboard players set #i.y weapons.calc -80
execute if score #i.turn weapons.calc matches 3 run scoreboard players set #i.x weapons.calc 61
execute if score #i.turn weapons.calc matches 3 run scoreboard players set #i.y weapons.calc 63
execute if score #i.turn weapons.calc matches 4 run scoreboard players set #i.x weapons.calc -98
execute if score #i.turn weapons.calc matches 4 run scoreboard players set #i.y weapons.calc -14
execute if score #i.turn weapons.calc matches 5 run scoreboard players set #i.x weapons.calc 84
execute if score #i.turn weapons.calc matches 5 run scoreboard players set #i.y weapons.calc -43
execute if score #i.turn weapons.calc matches 6 run scoreboard players set #i.x weapons.calc -26
execute if score #i.turn weapons.calc matches 6 run scoreboard players set #i.y weapons.calc 77
execute if score #i.turn weapons.calc matches 7 run scoreboard players set #i.x weapons.calc -46
execute if score #i.turn weapons.calc matches 7 run scoreboard players set #i.y weapons.calc -71
scoreboard players operation #i.x weapons.calc *= @s weapons.shake
scoreboard players operation #i.x weapons.calc /= #hundred weapons.calc
scoreboard players operation #i.y weapons.calc *= @s weapons.shake
scoreboard players operation #i.y weapons.calc /= #hundred weapons.calc
scoreboard players set #i.n weapons.calc 78
scoreboard players operation @s weapons.shake *= #i.n weapons.calc
scoreboard players operation @s weapons.shake /= #hundred weapons.calc
execute if score @s weapons.shake matches ..8 run function weapons:impact/shake/over
scoreboard players operation #i.dx weapons.calc = #i.x weapons.calc
scoreboard players operation #i.dx weapons.calc -= @s weapons.shake.x
scoreboard players operation #i.dy weapons.calc = #i.y weapons.calc
scoreboard players operation #i.dy weapons.calc -= @s weapons.shake.y
scoreboard players operation @s weapons.shake.x = #i.x weapons.calc
scoreboard players operation @s weapons.shake.y = #i.y weapons.calc
execute store result storage weapons:tmp shake.x double 0.01 run scoreboard players get #i.dx weapons.calc
execute store result storage weapons:tmp shake.y double 0.01 run scoreboard players get #i.dy weapons.calc
function weapons:impact/shake/turn with storage weapons:tmp shake
