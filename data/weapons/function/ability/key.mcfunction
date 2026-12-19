scoreboard players set #key weapons.calc 0
execute if score @s weapons.dropped matches 1.. run function weapons:ability/key/dropped
execute if items entity @s weapon.offhand *[minecraft:custom_data~{weapon: {}}] run function weapons:ability/key/swapped
scoreboard players add @s weapons.sneak_t 0
execute unless predicate weapons:sneaking run scoreboard players set @s weapons.sneak_t 0
execute unless score @s weapons.attack matches 1.. run scoreboard players set @s weapons.sneak_t 0
execute if predicate weapons:sneaking if score @s weapons.holding matches 1.. run scoreboard players set @s weapons.sneak_t -1
execute if predicate weapons:sneaking if score @s weapons.attack matches 1.. if score @s weapons.sneak_t matches 0.. run scoreboard players add @s weapons.sneak_t 1
execute if score @s weapons.sneak_t matches 1 run function weapons:ability/charge/begin
execute if score @s weapons.charging matches 1.. run function weapons:ability/charge/held
execute if score @s weapons.sneak_t matches 21 run function weapons:ability/key/ultimate
