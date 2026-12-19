# Macro {index}: key of the substat in that slot into args.key and #found = 1 (0 when empty).
$execute unless data storage weapons:tmp instance.stats[$(index)].key run return 0
$data modify storage weapons:tmp args.key set from storage weapons:tmp instance.stats[$(index)].key
scoreboard players set #found weapons.calc 1
