# As an enemy an attack hit (weapons:combat/hit; #hit_damage, #p.<name>, positioned at it,
# facing the attack's direction): takes the damage, more when an enchantment of the weapon is
# made for it, then the fire and the push of the hit. Out: #dealt, the damage it took. When the
# hit killed it, the abilities may do something there (weapons:ability/slain). The fire of the
# hit never shortens a fire that burns longer already.
# Smite / Bane of Arthropods / Impaling: bonus against their mobs
scoreboard players set #bonus weapons.calc 1000
execute if entity @s[type=#minecraft:sensitive_to_smite] run scoreboard players operation #bonus weapons.calc += #p.smite weapons.calc
execute if entity @s[type=#minecraft:sensitive_to_bane_of_arthropods] run scoreboard players operation #bonus weapons.calc += #p.bane weapons.calc
execute if entity @s[type=#minecraft:sensitive_to_impaling] run scoreboard players operation #bonus weapons.calc += #p.impaling weapons.calc
scoreboard players operation #amount weapons.calc = #hit_damage weapons.calc
scoreboard players operation #amount weapons.calc *= #bonus weapons.calc
scoreboard players operation #amount weapons.calc /= #thousand weapons.calc
scoreboard players operation #dealt weapons.calc = #amount weapons.calc
function weapons:combat/deal
execute store result score #left weapons.calc run data get entity @s Health 1000
execute if score #left weapons.calc matches ..0 run function weapons:ability/slain

scoreboard players set #fire weapons.calc 0
execute if score #p.burn weapons.calc matches 1.. store result score #fire weapons.calc run data get entity @s Fire
execute if score #p.burn weapons.calc matches 1.. if score #fire weapons.calc < #p.burn weapons.calc store result entity @s Fire short 1 run scoreboard players get #p.burn weapons.calc
execute if score #p.knockback weapons.calc matches 1.. run function weapons:combat/knockback
