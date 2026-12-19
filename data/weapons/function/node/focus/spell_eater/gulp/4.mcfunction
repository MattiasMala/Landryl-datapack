scoreboard players set #eater.ate weapons.calc 0
execute as @e[type=#minecraft:impact_projectiles, distance=..2.7] unless function weapons:node/focus/spell_eater/friendly at @s run function weapons:node/focus/spell_eater/swallow
execute if score #eater.ate weapons.calc matches 1.. run function weapons:node/focus/spell_eater/grow
