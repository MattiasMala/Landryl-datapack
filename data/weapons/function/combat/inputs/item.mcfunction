scoreboard players set #in.criticalRate weapons.calc 0
scoreboard players set #in.criticalDamageBonus weapons.calc 0
scoreboard players set #in.rawAttackSpeed weapons.calc 0
scoreboard players set #in.earthDamage weapons.calc 0
scoreboard players set #in.rawEarthDamage weapons.calc 0
scoreboard players set #in.thunderDamage weapons.calc 0
scoreboard players set #in.rawThunderDamage weapons.calc 0
scoreboard players set #in.waterDamage weapons.calc 0
scoreboard players set #in.rawWaterDamage weapons.calc 0
scoreboard players set #in.fireDamage weapons.calc 0
scoreboard players set #in.rawFireDamage weapons.calc 0
scoreboard players set #in.airDamage weapons.calc 0
scoreboard players set #in.rawAirDamage weapons.calc 0
scoreboard players set #in.lightDamage weapons.calc 0
scoreboard players set #in.rawLightDamage weapons.calc 0
scoreboard players set #in.darknessDamage weapons.calc 0
scoreboard players set #in.rawDarknessDamage weapons.calc 0
function weapons:combat/inputs/item_stats with storage weapons:tmp instance
scoreboard players set #in.min.earth weapons.calc 0
scoreboard players set #in.max.earth weapons.calc 0
execute if data storage weapons:tmp instance.damage.earth.min store result score #in.min.earth weapons.calc run data get storage weapons:tmp instance.damage.earth.min
execute if data storage weapons:tmp instance.damage.earth.max store result score #in.max.earth weapons.calc run data get storage weapons:tmp instance.damage.earth.max
scoreboard players set #in.min.thunder weapons.calc 0
scoreboard players set #in.max.thunder weapons.calc 0
execute if data storage weapons:tmp instance.damage.thunder.min store result score #in.min.thunder weapons.calc run data get storage weapons:tmp instance.damage.thunder.min
execute if data storage weapons:tmp instance.damage.thunder.max store result score #in.max.thunder weapons.calc run data get storage weapons:tmp instance.damage.thunder.max
scoreboard players set #in.min.water weapons.calc 0
scoreboard players set #in.max.water weapons.calc 0
execute if data storage weapons:tmp instance.damage.water.min store result score #in.min.water weapons.calc run data get storage weapons:tmp instance.damage.water.min
execute if data storage weapons:tmp instance.damage.water.max store result score #in.max.water weapons.calc run data get storage weapons:tmp instance.damage.water.max
scoreboard players set #in.min.fire weapons.calc 0
scoreboard players set #in.max.fire weapons.calc 0
execute if data storage weapons:tmp instance.damage.fire.min store result score #in.min.fire weapons.calc run data get storage weapons:tmp instance.damage.fire.min
execute if data storage weapons:tmp instance.damage.fire.max store result score #in.max.fire weapons.calc run data get storage weapons:tmp instance.damage.fire.max
scoreboard players set #in.min.air weapons.calc 0
scoreboard players set #in.max.air weapons.calc 0
execute if data storage weapons:tmp instance.damage.air.min store result score #in.min.air weapons.calc run data get storage weapons:tmp instance.damage.air.min
execute if data storage weapons:tmp instance.damage.air.max store result score #in.max.air weapons.calc run data get storage weapons:tmp instance.damage.air.max
scoreboard players set #in.min.light weapons.calc 0
scoreboard players set #in.max.light weapons.calc 0
execute if data storage weapons:tmp instance.damage.light.min store result score #in.min.light weapons.calc run data get storage weapons:tmp instance.damage.light.min
execute if data storage weapons:tmp instance.damage.light.max store result score #in.max.light weapons.calc run data get storage weapons:tmp instance.damage.light.max
scoreboard players set #in.min.darkness weapons.calc 0
scoreboard players set #in.max.darkness weapons.calc 0
execute if data storage weapons:tmp instance.damage.darkness.min store result score #in.min.darkness weapons.calc run data get storage weapons:tmp instance.damage.darkness.min
execute if data storage weapons:tmp instance.damage.darkness.max store result score #in.max.darkness weapons.calc run data get storage weapons:tmp instance.damage.darkness.max
scoreboard players set #in.min.elemental weapons.calc 0
scoreboard players set #in.max.elemental weapons.calc 0
execute if data storage weapons:tmp instance.damage.elemental.min store result score #in.min.elemental weapons.calc run data get storage weapons:tmp instance.damage.elemental.min
execute if data storage weapons:tmp instance.damage.elemental.max store result score #in.max.elemental weapons.calc run data get storage weapons:tmp instance.damage.elemental.max
scoreboard players set #in.sharp weapons.calc 0
execute if data storage weapons:tmp instance.enchantments[{id: "sharpness"}].level store result score #level weapons.calc run data get storage weapons:tmp instance.enchantments[{id: "sharpness"}].level
execute if data storage weapons:tmp instance.enchantments[{id: "sharpness"}].level run scoreboard players operation #in.sharp weapons.calc += #level weapons.calc
execute if data storage weapons:tmp instance.enchantments[{id: "power"}].level store result score #level weapons.calc run data get storage weapons:tmp instance.enchantments[{id: "power"}].level
execute if data storage weapons:tmp instance.enchantments[{id: "power"}].level run scoreboard players operation #in.sharp weapons.calc += #level weapons.calc
scoreboard players set #in.pieces.earth weapons.calc 1
scoreboard players set #in.pieces.thunder weapons.calc 1
scoreboard players set #in.pieces.water weapons.calc 1
scoreboard players set #in.pieces.fire weapons.calc 1
scoreboard players set #in.pieces.air weapons.calc 1
scoreboard players set #in.pieces.light weapons.calc 1
scoreboard players set #in.pieces.darkness weapons.calc 1
scoreboard players set #in.pieces.elemental weapons.calc 1
