scoreboard players set #eater.on weapons.calc 0
execute as @a[tag=weapons.master, limit=1] if score @s weapons.node.focus.spell_eater matches 1.. if score @s weapons.attack matches 1 run scoreboard players set #eater.on weapons.calc 1
execute unless score #eater.on weapons.calc matches 1 run return 0
execute unless score @s weapons.a.spell_eater_count matches 0.. run scoreboard players set @s weapons.a.spell_eater_count 0
execute if score @s weapons.a.spell_eater_count matches 0 run return run function weapons:node/focus/spell_eater/gulp/0
execute if score @s weapons.a.spell_eater_count matches 1 run return run function weapons:node/focus/spell_eater/gulp/1
execute if score @s weapons.a.spell_eater_count matches 2 run return run function weapons:node/focus/spell_eater/gulp/2
execute if score @s weapons.a.spell_eater_count matches 3 run return run function weapons:node/focus/spell_eater/gulp/3
execute if score @s weapons.a.spell_eater_count matches 4.. run return run function weapons:node/focus/spell_eater/gulp/4
