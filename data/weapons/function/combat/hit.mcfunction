execute if score #p.damage weapons.calc matches ..0 run return 0
scoreboard players operation #hit_damage weapons.calc = #p.damage weapons.calc
scoreboard players set #per_piece weapons.calc 20
execute if entity @s[tag=weapons.element.water] run function weapons:combat/hit/nested_execute_0
execute if entity @s[tag=weapons.element.fire] run function weapons:combat/hit/nested_execute_1
execute if entity @s[tag=weapons.element.air] run function weapons:combat/hit/nested_execute_2
execute if entity @s[tag=weapons.element.thunder] run function weapons:combat/hit/nested_execute_3
execute if entity @s[tag=weapons.element.earth] run function weapons:combat/hit/nested_execute_4
execute if entity @s[type=player] run return 0
execute if entity @s[tag=weapons.companion] run return 0
scoreboard players operation #hit_crit weapons.calc = #p.crit weapons.calc
execute if entity @s[tag=weapons.marked] run function weapons:ability/mark/hit
function weapons:ability/hit
execute if entity @s[type=armor_stand, tag=weapons.dummy] run function weapons:combat/dummy/hit
execute unless entity @s[type=armor_stand, tag=weapons.dummy] run function weapons:combat/hurt
scoreboard players operation #s.dealt weapons.calc += #dealt weapons.calc
execute if score #dealt weapons.calc matches 1.. as @a[tag=weapons.owner, limit=1] run function weapons:ability/super/hit
execute if entity @s[tag=weapons.marked] run function weapons:ability/mark/after
function weapons:ability/after
execute if score #dealt weapons.calc matches 1.. as @a[tag=weapons.owner, limit=1] if score @s weapons.id.lifeSteal matches 1.. unless score @s weapons.steal_t matches 1.. at @s run function weapons:health/steal
execute if score #dealt weapons.calc matches 1.. as @a[tag=weapons.owner, limit=1] if score @s weapons.id.manaSteal matches 1.. unless score @s weapons.msteal_t matches 1.. at @s run function weapons:ability/mana/steal
execute if score #attack_hit weapons.calc matches 1 positioned ~ ~1 ~ run function weapons:combat/hit/effect
execute if score #p.trail weapons.calc matches 1.. positioned ~ ~1 ~ run function weapons:combat/hit/effect
