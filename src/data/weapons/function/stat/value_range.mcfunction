# Macro {key, value}: the substat's range of this weapon into #low #high, the value into #value.
$execute store result score #low weapons.calc run data get storage weapons:tmp model.stats.$(key).min
$execute store result score #high weapons.calc run data get storage weapons:tmp model.stats.$(key).max
$scoreboard players set #value weapons.calc $(value)
