execute store result score #value weapons.calc run data get storage weapons:tmp effective.earth_damage
scoreboard players operation @s weapons.id.earthDamage += #value weapons.calc
execute store result score #value weapons.calc run data get storage weapons:tmp effective.water_damage_raw
scoreboard players operation @s weapons.id.rawWaterDamage += #value weapons.calc
execute store result score #value weapons.calc run data get storage weapons:tmp effective.critical_damage_bonus
scoreboard players operation @s weapons.id.criticalDamageBonus += #value weapons.calc
