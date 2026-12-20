scoreboard players operation #damage weapons.calc = @s weapons.hurt
scoreboard players set @s weapons.hurt 0
scoreboard players set #t weapons.calc 25
scoreboard players operation #damage weapons.calc *= #t weapons.calc
scoreboard players operation #damage weapons.calc /= #ten weapons.calc
scoreboard players set #taken weapons.calc 1000
scoreboard players operation #reduction weapons.calc = @s weapons.reduction
execute if score #reduction weapons.calc matches ..-1 run scoreboard players set #reduction weapons.calc 0
execute if score #reduction weapons.calc matches 1001.. run scoreboard players set #reduction weapons.calc 1000
function weapons:health/hurt/less
scoreboard players set #epf weapons.calc 0
scoreboard players set #t weapons.calc 1
scoreboard players operation #t weapons.calc *= @s weapons.protection.protection
scoreboard players operation #epf weapons.calc += #t weapons.calc
scoreboard players set #t weapons.calc 2
scoreboard players operation #t weapons.calc *= @s weapons.protection.fire_protection
execute if score @s weapons.hit.fire matches 1.. run scoreboard players operation #epf weapons.calc += #t weapons.calc
scoreboard players set #t weapons.calc 2
scoreboard players operation #t weapons.calc *= @s weapons.protection.blast_protection
execute if score @s weapons.hit.explosion matches 1.. run scoreboard players operation #epf weapons.calc += #t weapons.calc
scoreboard players set #t weapons.calc 2
scoreboard players operation #t weapons.calc *= @s weapons.protection.projectile_protection
execute if score @s weapons.hit.projectile matches 1.. run scoreboard players operation #epf weapons.calc += #t weapons.calc
scoreboard players set #t weapons.calc 3
scoreboard players operation #t weapons.calc *= @s weapons.protection.feather_falling
execute if score @s weapons.hit.fall matches 1.. run scoreboard players operation #epf weapons.calc += #t weapons.calc
scoreboard players set #reduction weapons.calc 40
scoreboard players operation #reduction weapons.calc *= #epf weapons.calc
execute if score #reduction weapons.calc matches 801.. run scoreboard players set #reduction weapons.calc 800
function weapons:health/hurt/less
scoreboard players set #reduction weapons.calc 0
scoreboard players set #wheel weapons.calc 0
execute if score @s weapons.hit_element matches 1 run function weapons:health/hurt/nested_execute_0
execute if score @s weapons.hit_element matches 2 run function weapons:health/hurt/nested_execute_1
execute if score @s weapons.hit_element matches 3 run function weapons:health/hurt/nested_execute_2
execute if score @s weapons.hit_element matches 4 run function weapons:health/hurt/nested_execute_3
execute if score @s weapons.hit_element matches 5 run function weapons:health/hurt/nested_execute_4
execute if score @s weapons.hit_element matches 6 run function weapons:health/hurt/nested_execute_5
execute if score @s weapons.hit_element matches 7 run function weapons:health/hurt/nested_execute_6
execute if score #reduction weapons.calc matches ..-1001 run scoreboard players set #reduction weapons.calc -1000
execute if score #reduction weapons.calc matches 801.. run scoreboard players set #reduction weapons.calc 800
function weapons:health/hurt/less
execute if score #taken weapons.calc matches ..99 run scoreboard players set #taken weapons.calc 100
scoreboard players operation #damage weapons.calc *= #taken weapons.calc
scoreboard players operation #damage weapons.calc /= #thousand weapons.calc
scoreboard players add #wheel weapons.calc 1000
scoreboard players operation #damage weapons.calc *= #wheel weapons.calc
scoreboard players operation #damage weapons.calc /= #thousand weapons.calc
scoreboard players set #t weapons.calc 40
scoreboard players operation #t weapons.calc *= @s weapons.pieces.darkness
scoreboard players add #t weapons.calc 1000
scoreboard players operation #damage weapons.calc *= #t weapons.calc
scoreboard players operation #damage weapons.calc /= #thousand weapons.calc
execute if score @s weapons.guarding matches 1.. run function weapons:move/gladius/block
function weapons:ability/hurt
scoreboard players operation @s weapons.hp -= #damage weapons.calc
