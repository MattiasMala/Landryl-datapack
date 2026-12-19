$execute unless data storage weapons:tmp instance.stats[$(index)].key run return 0
$data modify storage weapons:tmp args.key set from storage weapons:tmp instance.stats[$(index)].key
scoreboard players set #found weapons.calc 1
