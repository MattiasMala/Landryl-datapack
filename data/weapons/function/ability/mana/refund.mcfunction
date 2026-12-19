scoreboard players operation @s weapons.mana += @s weapons.a.mana_spent
scoreboard players set @s weapons.a.mana_spent 0
function weapons:ability/mana/cap
scoreboard players operation @s weapons.hp += @s weapons.a.toll_spent
scoreboard players set @s weapons.a.toll_spent 0
execute if score @s weapons.hp > @s weapons.max_hp run scoreboard players operation @s weapons.hp = @s weapons.max_hp
