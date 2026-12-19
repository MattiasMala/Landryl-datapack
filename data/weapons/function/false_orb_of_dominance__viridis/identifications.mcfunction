execute store result score #value weapons.calc run data get storage weapons:tmp effective.fire_damage
scoreboard players operation @s weapons.id.fireDamage += #value weapons.calc
execute store result score #value weapons.calc run data get storage weapons:tmp effective.air_damage
scoreboard players operation @s weapons.id.airDamage += #value weapons.calc
execute store result score #value weapons.calc run data get storage weapons:tmp effective.fire_damage_raw
scoreboard players operation @s weapons.id.rawFireDamage += #value weapons.calc
execute store result score #value weapons.calc run data get storage weapons:tmp effective.air_damage_raw
scoreboard players operation @s weapons.id.rawAirDamage += #value weapons.calc
execute store result score #value weapons.calc run data get storage weapons:tmp effective.critical_rate
scoreboard players operation @s weapons.id.criticalRate += #value weapons.calc
execute store result score #value weapons.calc run data get storage weapons:tmp effective.critical_damage_bonus
scoreboard players operation @s weapons.id.criticalDamageBonus += #value weapons.calc
execute store result score #value weapons.calc run data get storage weapons:tmp effective.spell_cost
scoreboard players operation @s weapons.id.spellCost += #value weapons.calc
execute store result score #value weapons.calc run data get storage weapons:tmp effective.spell_cooldown
scoreboard players operation @s weapons.id.spellCooldown += #value weapons.calc
