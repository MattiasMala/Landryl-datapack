execute unless score @s weapons.attack matches 5 run return 0
execute if score @s weapons.hit.projectile matches 1.. run return 0
execute if score @s weapons.hit.fall matches 1.. run return 0
execute if score @s weapons.hit.fire matches 1.. run return 0
execute if score @s weapons.hit.explosion matches 1.. run return 0
execute on attacker run tag @s[type=!#weapons:not_target, type=!player, tag=!weapons.thing] add weapons.target
execute unless entity @e[tag=weapons.target] run return 0
execute at @s run function weapons:node/gravis/spiked_armour/sting
