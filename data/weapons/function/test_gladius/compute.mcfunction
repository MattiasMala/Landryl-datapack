data modify storage weapons:tmp effective set value {}
data remove storage weapons:tmp current
data modify storage weapons:tmp current set from storage weapons:tmp instance.stats[0]
execute if data storage weapons:tmp current{key: "earth_damage"} run function weapons:test_gladius/stat/earth_damage/value
execute if data storage weapons:tmp current{key: "water_damage_raw"} run function weapons:test_gladius/stat/water_damage_raw/value
execute if data storage weapons:tmp current{key: "critical_damage_bonus"} run function weapons:test_gladius/stat/critical_damage_bonus/value
data remove storage weapons:tmp current
data modify storage weapons:tmp current set from storage weapons:tmp instance.stats[1]
execute if data storage weapons:tmp current{key: "earth_damage"} run function weapons:test_gladius/stat/earth_damage/value
execute if data storage weapons:tmp current{key: "water_damage_raw"} run function weapons:test_gladius/stat/water_damage_raw/value
execute if data storage weapons:tmp current{key: "critical_damage_bonus"} run function weapons:test_gladius/stat/critical_damage_bonus/value
data remove storage weapons:tmp current
data modify storage weapons:tmp current set from storage weapons:tmp instance.stats[2]
execute if data storage weapons:tmp current{key: "earth_damage"} run function weapons:test_gladius/stat/earth_damage/value
execute if data storage weapons:tmp current{key: "water_damage_raw"} run function weapons:test_gladius/stat/water_damage_raw/value
execute if data storage weapons:tmp current{key: "critical_damage_bonus"} run function weapons:test_gladius/stat/critical_damage_bonus/value
data remove storage weapons:tmp current
data modify storage weapons:tmp current set from storage weapons:tmp instance.stats[3]
execute if data storage weapons:tmp current{key: "earth_damage"} run function weapons:test_gladius/stat/earth_damage/value
execute if data storage weapons:tmp current{key: "water_damage_raw"} run function weapons:test_gladius/stat/water_damage_raw/value
execute if data storage weapons:tmp current{key: "critical_damage_bonus"} run function weapons:test_gladius/stat/critical_damage_bonus/value
data remove storage weapons:tmp current
data modify storage weapons:tmp current set from storage weapons:tmp instance.stats[4]
execute if data storage weapons:tmp current{key: "earth_damage"} run function weapons:test_gladius/stat/earth_damage/value
execute if data storage weapons:tmp current{key: "water_damage_raw"} run function weapons:test_gladius/stat/water_damage_raw/value
execute if data storage weapons:tmp current{key: "critical_damage_bonus"} run function weapons:test_gladius/stat/critical_damage_bonus/value
data remove storage weapons:tmp current
data modify storage weapons:tmp current set from storage weapons:tmp instance.stats[5]
execute if data storage weapons:tmp current{key: "earth_damage"} run function weapons:test_gladius/stat/earth_damage/value
execute if data storage weapons:tmp current{key: "water_damage_raw"} run function weapons:test_gladius/stat/water_damage_raw/value
execute if data storage weapons:tmp current{key: "critical_damage_bonus"} run function weapons:test_gladius/stat/critical_damage_bonus/value
data remove storage weapons:tmp current
data modify storage weapons:tmp current set from storage weapons:tmp instance.stats[6]
execute if data storage weapons:tmp current{key: "earth_damage"} run function weapons:test_gladius/stat/earth_damage/value
execute if data storage weapons:tmp current{key: "water_damage_raw"} run function weapons:test_gladius/stat/water_damage_raw/value
execute if data storage weapons:tmp current{key: "critical_damage_bonus"} run function weapons:test_gladius/stat/critical_damage_bonus/value
