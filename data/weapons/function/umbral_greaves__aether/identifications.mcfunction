execute store result score #value weapons.calc run data get storage weapons:tmp effective.darkness_damage
scoreboard players operation @s weapons.id.darknessDamage += #value weapons.calc
execute store result score #value weapons.calc run data get storage weapons:tmp effective.darkness_damage_raw
scoreboard players operation @s weapons.id.rawDarknessDamage += #value weapons.calc
execute store result score #value weapons.calc run data get storage weapons:tmp effective.critical_damage_bonus
scoreboard players operation @s weapons.id.criticalDamageBonus += #value weapons.calc
execute store result score #value weapons.calc run data get storage weapons:tmp effective.spell_cooldown
scoreboard players operation @s weapons.id.spellCooldown += #value weapons.calc
