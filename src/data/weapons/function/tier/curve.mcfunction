# Macro {speed}: the category's damage for that attack speed at the model's tier into #min #max.
$execute store result score #min weapons.calc run data get storage weapons:tmp model.curve[$(speed)].min
$execute store result score #max weapons.calc run data get storage weapons:tmp model.curve[$(speed)].max
