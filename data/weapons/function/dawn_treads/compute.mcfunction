data modify storage weapons:tmp effective set value {}
data remove storage weapons:tmp current
data modify storage weapons:tmp current set from storage weapons:tmp instance.stats[0]
execute if data storage weapons:tmp current{key: "light_damage"} run function weapons:dawn_treads/stat/light_damage/value
execute if data storage weapons:tmp current{key: "light_defence"} run function weapons:dawn_treads/stat/light_defence/value
execute if data storage weapons:tmp current{key: "healing_efficiency"} run function weapons:dawn_treads/stat/healing_efficiency/value
data remove storage weapons:tmp current
data modify storage weapons:tmp current set from storage weapons:tmp instance.stats[1]
execute if data storage weapons:tmp current{key: "light_damage"} run function weapons:dawn_treads/stat/light_damage/value
execute if data storage weapons:tmp current{key: "light_defence"} run function weapons:dawn_treads/stat/light_defence/value
execute if data storage weapons:tmp current{key: "healing_efficiency"} run function weapons:dawn_treads/stat/healing_efficiency/value
data remove storage weapons:tmp current
data modify storage weapons:tmp current set from storage weapons:tmp instance.stats[2]
execute if data storage weapons:tmp current{key: "light_damage"} run function weapons:dawn_treads/stat/light_damage/value
execute if data storage weapons:tmp current{key: "light_defence"} run function weapons:dawn_treads/stat/light_defence/value
execute if data storage weapons:tmp current{key: "healing_efficiency"} run function weapons:dawn_treads/stat/healing_efficiency/value
