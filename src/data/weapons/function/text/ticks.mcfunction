# Macro {tier}: ticks between two attacks of that tier into #ticks.
$execute store result score #ticks weapons.calc run data get storage weapons:db speed_ticks[$(tier)]
