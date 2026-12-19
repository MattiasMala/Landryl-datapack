execute store result score #value weapons.calc run data get storage weapons:tmp effective.thunder_damage
scoreboard players operation @s weapons.id.thunderDamage += #value weapons.calc
execute store result score #value weapons.calc run data get storage weapons:tmp effective.critical_rate
scoreboard players operation @s weapons.id.criticalRate += #value weapons.calc
execute store result score #value weapons.calc run data get storage weapons:tmp effective.critical_damage_bonus
scoreboard players operation @s weapons.id.criticalDamageBonus += #value weapons.calc
