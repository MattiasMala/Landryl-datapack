execute if score @s weapons.skill.strength matches 101.. run scoreboard players set @s weapons.skill.strength 100
execute if score @s weapons.skill.dexterity matches 101.. run scoreboard players set @s weapons.skill.dexterity 100
execute if score @s weapons.skill.intelligence matches 101.. run scoreboard players set @s weapons.skill.intelligence 100
execute if score @s weapons.skill.defence matches 101.. run scoreboard players set @s weapons.skill.defence 100
execute if score @s weapons.skill.agility matches 101.. run scoreboard players set @s weapons.skill.agility 100
execute unless score @s weapons.player_level matches 1.. run scoreboard players set @s weapons.player_level 1
execute if score @s weapons.player_level matches 101.. run scoreboard players set @s weapons.player_level 100
scoreboard players operation @s weapons.max_hp = @s weapons.player_level
scoreboard players remove @s weapons.max_hp 1
scoreboard players set #t weapons.calc 900
scoreboard players operation @s weapons.max_hp *= #t weapons.calc
scoreboard players set #t weapons.calc 99
scoreboard players operation @s weapons.max_hp /= #t weapons.calc
scoreboard players add @s weapons.max_hp 100
scoreboard players operation @s weapons.max_hp += @s weapons.armour_health
scoreboard players operation @s weapons.max_hp += @s weapons.id.rawHealth
scoreboard players set #t weapons.calc 5
scoreboard players operation #t weapons.calc *= @s weapons.skill.strength
scoreboard players add #t weapons.calc 1000
scoreboard players operation @s weapons.max_hp *= #t weapons.calc
scoreboard players operation @s weapons.max_hp /= #thousand weapons.calc
execute if score @s weapons.max_hp matches ..0 run scoreboard players set @s weapons.max_hp 1
scoreboard players set @s weapons.reduction 2
scoreboard players operation @s weapons.reduction *= @s weapons.skill.defence
scoreboard players operation @s weapons.mana_max = @s weapons.player_level
scoreboard players remove @s weapons.mana_max 1
scoreboard players set #t weapons.calc 100
scoreboard players operation @s weapons.mana_max *= #t weapons.calc
scoreboard players set #t weapons.calc 99
scoreboard players operation @s weapons.mana_max /= #t weapons.calc
scoreboard players add @s weapons.mana_max 100
scoreboard players operation #u weapons.calc = @s weapons.player_level
scoreboard players remove #u weapons.calc 1
scoreboard players set #t weapons.calc 900
scoreboard players operation #u weapons.calc *= #t weapons.calc
scoreboard players set #t weapons.calc 99
scoreboard players operation #u weapons.calc /= #t weapons.calc
scoreboard players add #u weapons.calc 100
scoreboard players operation @s weapons.a.mana_per_hp = @s weapons.mana_max
scoreboard players operation @s weapons.a.mana_per_hp *= #thousand weapons.calc
scoreboard players operation @s weapons.a.mana_per_hp /= #u weapons.calc
scoreboard players operation @s weapons.mana_max += @s weapons.id.rawMaxMana
execute if score @s weapons.mana_max matches ..0 run scoreboard players set @s weapons.mana_max 0
execute unless score @s weapons.mana matches 0.. run function weapons:ability/mana/fill
scoreboard players operation #t weapons.calc = @s weapons.mana_max
scoreboard players operation #t weapons.calc *= #thousand weapons.calc
execute if score @s weapons.mana > #t weapons.calc run scoreboard players operation @s weapons.mana = #t weapons.calc
attribute @s minecraft:movement_speed modifier remove weapons:agility
execute if score @s weapons.skill.agility matches 1.. run function weapons:player/passives/nested_execute_0
