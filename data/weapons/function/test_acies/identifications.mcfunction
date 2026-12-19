execute store result score #value weapons.calc run data get storage weapons:tmp effective.air_damage
scoreboard players operation @s weapons.id.airDamage += #value weapons.calc
execute store result score #value weapons.calc run data get storage weapons:tmp effective.air_damage_raw
scoreboard players operation @s weapons.id.rawAirDamage += #value weapons.calc
execute store result score #value weapons.calc run data get storage weapons:tmp effective.critical_rate
scoreboard players operation @s weapons.id.criticalRate += #value weapons.calc
