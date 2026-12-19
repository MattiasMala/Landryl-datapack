execute store result score #value weapons.calc run data get storage weapons:tmp effective.fire_damage
scoreboard players operation @s weapons.id.fireDamage += #value weapons.calc
execute store result score #value weapons.calc run data get storage weapons:tmp effective.fire_damage_raw
scoreboard players operation @s weapons.id.rawFireDamage += #value weapons.calc
execute store result score #value weapons.calc run data get storage weapons:tmp effective.fire_defence
scoreboard players operation @s weapons.id.fireDefence += #value weapons.calc
execute store result score #value weapons.calc run data get storage weapons:tmp effective.water_defence
scoreboard players operation @s weapons.id.waterDefence += #value weapons.calc
execute store result score #value weapons.calc run data get storage weapons:tmp effective.critical_rate
scoreboard players operation @s weapons.id.criticalRate += #value weapons.calc
execute store result score #value weapons.calc run data get storage weapons:tmp effective.healing_efficiency
scoreboard players operation @s weapons.id.healingEfficiency += #value weapons.calc
