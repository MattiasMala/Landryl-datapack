scoreboard players set #element_count weapons.calc 0
execute if data storage weapons:tmp instance.stats[{key: "fire_damage"}] run scoreboard players add #element_count weapons.calc 1
execute if data storage weapons:tmp instance.stats[{key: "air_damage"}] run scoreboard players add #element_count weapons.calc 1
