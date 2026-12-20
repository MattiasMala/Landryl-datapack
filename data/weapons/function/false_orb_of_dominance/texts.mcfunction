data modify storage weapons:tmp text.dps set value {text: "", extra: [{text: "", font: "minecraft:offset/landryl_quad/12", color: "#FFFFB8"}, {text: "\U000d0001", font: "minecraft:space"}, {text: "DPS", font: "minecraft:language/landryl", color: "#FCFCFC"}]}
function weapons:text/info
execute if data storage weapons:tmp text.elements.extra[0] run data modify storage weapons:tmp text.elements.extra[0].color set value "#FFFFC4"
data remove storage weapons:tmp current
data modify storage weapons:tmp current set from storage weapons:tmp instance.enchantments[0]
data modify storage weapons:tmp text.frame_0 set value {text: "", extra: [{text: "\ue007", font: "minecraft:tooltip/requirement/frame", color: "white"}, {text: "\U000cffe7", font: "minecraft:space"}]}
execute if data storage weapons:tmp current.id run data modify storage weapons:tmp text.frame_0 set value {text: "", extra: [{text: "\ue001", font: "minecraft:tooltip/requirement/frame", color: "white"}, {text: "\U000cffe7", font: "minecraft:space"}]}
function weapons:enchantment/texts
data modify storage weapons:tmp text.enchantment_0 set from storage weapons:tmp enchantment_group
data modify storage weapons:tmp text.level_0 set from storage weapons:tmp level_group
data remove storage weapons:tmp current
data modify storage weapons:tmp current set from storage weapons:tmp instance.enchantments[1]
data modify storage weapons:tmp text.frame_1 set value {text: "", extra: [{text: "\ue007", font: "minecraft:tooltip/requirement/frame", color: "white"}, {text: "\U000cffe7", font: "minecraft:space"}]}
execute if data storage weapons:tmp current.id run data modify storage weapons:tmp text.frame_1 set value {text: "", extra: [{text: "\ue001", font: "minecraft:tooltip/requirement/frame", color: "white"}, {text: "\U000cffe7", font: "minecraft:space"}]}
function weapons:enchantment/texts
data modify storage weapons:tmp text.enchantment_1 set from storage weapons:tmp enchantment_group
data modify storage weapons:tmp text.level_1 set from storage weapons:tmp level_group
data remove storage weapons:tmp current
data modify storage weapons:tmp current set from storage weapons:tmp instance.enchantments[2]
data modify storage weapons:tmp text.frame_2 set value {text: "", extra: [{text: "\ue007", font: "minecraft:tooltip/requirement/frame", color: "white"}, {text: "\U000cffe7", font: "minecraft:space"}]}
execute if data storage weapons:tmp current.id run data modify storage weapons:tmp text.frame_2 set value {text: "", extra: [{text: "\ue001", font: "minecraft:tooltip/requirement/frame", color: "white"}, {text: "\U000cffe7", font: "minecraft:space"}]}
function weapons:enchantment/texts
data modify storage weapons:tmp text.enchantment_2 set from storage weapons:tmp enchantment_group
data modify storage weapons:tmp text.level_2 set from storage weapons:tmp level_group
data remove storage weapons:tmp current
data modify storage weapons:tmp current set from storage weapons:tmp instance.enchantments[3]
data modify storage weapons:tmp text.frame_3 set value {text: "", extra: [{text: "\ue007", font: "minecraft:tooltip/requirement/frame", color: "white"}, {text: "\U000cffe7", font: "minecraft:space"}]}
execute if data storage weapons:tmp current.id run data modify storage weapons:tmp text.frame_3 set value {text: "", extra: [{text: "\ue001", font: "minecraft:tooltip/requirement/frame", color: "white"}, {text: "\U000cffe7", font: "minecraft:space"}]}
function weapons:enchantment/texts
data modify storage weapons:tmp text.enchantment_3 set from storage weapons:tmp enchantment_group
data modify storage weapons:tmp text.level_3 set from storage weapons:tmp level_group
data remove storage weapons:tmp current
data modify storage weapons:tmp current set from storage weapons:tmp instance.enchantments[4]
data modify storage weapons:tmp text.frame_4 set value {text: "", extra: [{text: "\ue007", font: "minecraft:tooltip/requirement/frame", color: "white"}, {text: "\U000cffe7", font: "minecraft:space"}]}
execute if data storage weapons:tmp current.id run data modify storage weapons:tmp text.frame_4 set value {text: "", extra: [{text: "\ue001", font: "minecraft:tooltip/requirement/frame", color: "white"}, {text: "\U000cffe7", font: "minecraft:space"}]}
function weapons:enchantment/texts
data modify storage weapons:tmp text.enchantment_4 set from storage weapons:tmp enchantment_group
data modify storage weapons:tmp text.level_4 set from storage weapons:tmp level_group
data modify storage weapons:tmp text.stat_lines set value []
data remove storage weapons:tmp current
data modify storage weapons:tmp current set from storage weapons:tmp instance.stats[0]
execute if data storage weapons:tmp current{key: "fire_damage"} run function weapons:false_orb_of_dominance/stat/fire_damage/line
execute if data storage weapons:tmp current{key: "air_damage"} run function weapons:false_orb_of_dominance/stat/air_damage/line
execute if data storage weapons:tmp current{key: "fire_damage_raw"} run function weapons:false_orb_of_dominance/stat/fire_damage_raw/line
execute if data storage weapons:tmp current{key: "air_damage_raw"} run function weapons:false_orb_of_dominance/stat/air_damage_raw/line
execute if data storage weapons:tmp current{key: "critical_rate"} run function weapons:false_orb_of_dominance/stat/critical_rate/line
execute if data storage weapons:tmp current{key: "critical_damage_bonus"} run function weapons:false_orb_of_dominance/stat/critical_damage_bonus/line
execute if data storage weapons:tmp current{key: "spell_cost"} run function weapons:false_orb_of_dominance/stat/spell_cost/line
execute if data storage weapons:tmp current{key: "spell_cooldown"} run function weapons:false_orb_of_dominance/stat/spell_cooldown/line
execute if data storage weapons:tmp current{key: "earth_damage"} run function weapons:false_orb_of_dominance/stat/earth_damage/line
execute if data storage weapons:tmp current{key: "earth_damage_raw"} run function weapons:false_orb_of_dominance/stat/earth_damage_raw/line
execute if data storage weapons:tmp current{key: "thunder_damage"} run function weapons:false_orb_of_dominance/stat/thunder_damage/line
execute if data storage weapons:tmp current{key: "thunder_damage_raw"} run function weapons:false_orb_of_dominance/stat/thunder_damage_raw/line
execute if data storage weapons:tmp current{key: "water_damage"} run function weapons:false_orb_of_dominance/stat/water_damage/line
execute if data storage weapons:tmp current{key: "water_damage_raw"} run function weapons:false_orb_of_dominance/stat/water_damage_raw/line
execute if data storage weapons:tmp current{key: "light_damage"} run function weapons:false_orb_of_dominance/stat/light_damage/line
execute if data storage weapons:tmp current{key: "light_damage_raw"} run function weapons:false_orb_of_dominance/stat/light_damage_raw/line
execute if data storage weapons:tmp current{key: "darkness_damage"} run function weapons:false_orb_of_dominance/stat/darkness_damage/line
execute if data storage weapons:tmp current{key: "darkness_damage_raw"} run function weapons:false_orb_of_dominance/stat/darkness_damage_raw/line
execute if data storage weapons:tmp current{key: "attack_speed"} run function weapons:false_orb_of_dominance/stat/attack_speed/line
execute if data storage weapons:tmp current{key: "spell_duration"} run function weapons:false_orb_of_dominance/stat/spell_duration/line
execute if data storage weapons:tmp current{key: "spell_range"} run function weapons:false_orb_of_dominance/stat/spell_range/line
execute if data storage weapons:tmp current{key: "spell_efficiency"} run function weapons:false_orb_of_dominance/stat/spell_efficiency/line
execute if data storage weapons:tmp current{key: "spell_homing"} run function weapons:false_orb_of_dominance/stat/spell_homing/line
execute if data storage weapons:tmp current{key: "max_mana"} run function weapons:false_orb_of_dominance/stat/max_mana/line
execute if data storage weapons:tmp current{key: "mana_steal"} run function weapons:false_orb_of_dominance/stat/mana_steal/line
execute if data storage weapons:tmp current{key: "mana_regen"} run function weapons:false_orb_of_dominance/stat/mana_regen/line
execute if data storage weapons:tmp current{key: "earth_defence"} run function weapons:false_orb_of_dominance/stat/earth_defence/line
execute if data storage weapons:tmp current{key: "thunder_defence"} run function weapons:false_orb_of_dominance/stat/thunder_defence/line
execute if data storage weapons:tmp current{key: "water_defence"} run function weapons:false_orb_of_dominance/stat/water_defence/line
execute if data storage weapons:tmp current{key: "fire_defence"} run function weapons:false_orb_of_dominance/stat/fire_defence/line
execute if data storage weapons:tmp current{key: "air_defence"} run function weapons:false_orb_of_dominance/stat/air_defence/line
execute if data storage weapons:tmp current{key: "light_defence"} run function weapons:false_orb_of_dominance/stat/light_defence/line
execute if data storage weapons:tmp current{key: "darkness_defence"} run function weapons:false_orb_of_dominance/stat/darkness_defence/line
execute if data storage weapons:tmp current{key: "health"} run function weapons:false_orb_of_dominance/stat/health/line
execute if data storage weapons:tmp current{key: "health_regen"} run function weapons:false_orb_of_dominance/stat/health_regen/line
execute if data storage weapons:tmp current{key: "health_regen_raw"} run function weapons:false_orb_of_dominance/stat/health_regen_raw/line
execute if data storage weapons:tmp current{key: "life_steal"} run function weapons:false_orb_of_dominance/stat/life_steal/line
execute if data storage weapons:tmp current{key: "healing_efficiency"} run function weapons:false_orb_of_dominance/stat/healing_efficiency/line
execute if data storage weapons:tmp current.key run data modify storage weapons:tmp text.stat_lines append from storage weapons:tmp line
data remove storage weapons:tmp current
data modify storage weapons:tmp current set from storage weapons:tmp instance.stats[1]
execute if data storage weapons:tmp current{key: "fire_damage"} run function weapons:false_orb_of_dominance/stat/fire_damage/line
execute if data storage weapons:tmp current{key: "air_damage"} run function weapons:false_orb_of_dominance/stat/air_damage/line
execute if data storage weapons:tmp current{key: "fire_damage_raw"} run function weapons:false_orb_of_dominance/stat/fire_damage_raw/line
execute if data storage weapons:tmp current{key: "air_damage_raw"} run function weapons:false_orb_of_dominance/stat/air_damage_raw/line
execute if data storage weapons:tmp current{key: "critical_rate"} run function weapons:false_orb_of_dominance/stat/critical_rate/line
execute if data storage weapons:tmp current{key: "critical_damage_bonus"} run function weapons:false_orb_of_dominance/stat/critical_damage_bonus/line
execute if data storage weapons:tmp current{key: "spell_cost"} run function weapons:false_orb_of_dominance/stat/spell_cost/line
execute if data storage weapons:tmp current{key: "spell_cooldown"} run function weapons:false_orb_of_dominance/stat/spell_cooldown/line
execute if data storage weapons:tmp current{key: "earth_damage"} run function weapons:false_orb_of_dominance/stat/earth_damage/line
execute if data storage weapons:tmp current{key: "earth_damage_raw"} run function weapons:false_orb_of_dominance/stat/earth_damage_raw/line
execute if data storage weapons:tmp current{key: "thunder_damage"} run function weapons:false_orb_of_dominance/stat/thunder_damage/line
execute if data storage weapons:tmp current{key: "thunder_damage_raw"} run function weapons:false_orb_of_dominance/stat/thunder_damage_raw/line
execute if data storage weapons:tmp current{key: "water_damage"} run function weapons:false_orb_of_dominance/stat/water_damage/line
execute if data storage weapons:tmp current{key: "water_damage_raw"} run function weapons:false_orb_of_dominance/stat/water_damage_raw/line
execute if data storage weapons:tmp current{key: "light_damage"} run function weapons:false_orb_of_dominance/stat/light_damage/line
execute if data storage weapons:tmp current{key: "light_damage_raw"} run function weapons:false_orb_of_dominance/stat/light_damage_raw/line
execute if data storage weapons:tmp current{key: "darkness_damage"} run function weapons:false_orb_of_dominance/stat/darkness_damage/line
execute if data storage weapons:tmp current{key: "darkness_damage_raw"} run function weapons:false_orb_of_dominance/stat/darkness_damage_raw/line
execute if data storage weapons:tmp current{key: "attack_speed"} run function weapons:false_orb_of_dominance/stat/attack_speed/line
execute if data storage weapons:tmp current{key: "spell_duration"} run function weapons:false_orb_of_dominance/stat/spell_duration/line
execute if data storage weapons:tmp current{key: "spell_range"} run function weapons:false_orb_of_dominance/stat/spell_range/line
execute if data storage weapons:tmp current{key: "spell_efficiency"} run function weapons:false_orb_of_dominance/stat/spell_efficiency/line
execute if data storage weapons:tmp current{key: "spell_homing"} run function weapons:false_orb_of_dominance/stat/spell_homing/line
execute if data storage weapons:tmp current{key: "max_mana"} run function weapons:false_orb_of_dominance/stat/max_mana/line
execute if data storage weapons:tmp current{key: "mana_steal"} run function weapons:false_orb_of_dominance/stat/mana_steal/line
execute if data storage weapons:tmp current{key: "mana_regen"} run function weapons:false_orb_of_dominance/stat/mana_regen/line
execute if data storage weapons:tmp current{key: "earth_defence"} run function weapons:false_orb_of_dominance/stat/earth_defence/line
execute if data storage weapons:tmp current{key: "thunder_defence"} run function weapons:false_orb_of_dominance/stat/thunder_defence/line
execute if data storage weapons:tmp current{key: "water_defence"} run function weapons:false_orb_of_dominance/stat/water_defence/line
execute if data storage weapons:tmp current{key: "fire_defence"} run function weapons:false_orb_of_dominance/stat/fire_defence/line
execute if data storage weapons:tmp current{key: "air_defence"} run function weapons:false_orb_of_dominance/stat/air_defence/line
execute if data storage weapons:tmp current{key: "light_defence"} run function weapons:false_orb_of_dominance/stat/light_defence/line
execute if data storage weapons:tmp current{key: "darkness_defence"} run function weapons:false_orb_of_dominance/stat/darkness_defence/line
execute if data storage weapons:tmp current{key: "health"} run function weapons:false_orb_of_dominance/stat/health/line
execute if data storage weapons:tmp current{key: "health_regen"} run function weapons:false_orb_of_dominance/stat/health_regen/line
execute if data storage weapons:tmp current{key: "health_regen_raw"} run function weapons:false_orb_of_dominance/stat/health_regen_raw/line
execute if data storage weapons:tmp current{key: "life_steal"} run function weapons:false_orb_of_dominance/stat/life_steal/line
execute if data storage weapons:tmp current{key: "healing_efficiency"} run function weapons:false_orb_of_dominance/stat/healing_efficiency/line
execute if data storage weapons:tmp current.key run data modify storage weapons:tmp text.stat_lines append from storage weapons:tmp line
data remove storage weapons:tmp current
data modify storage weapons:tmp current set from storage weapons:tmp instance.stats[2]
execute if data storage weapons:tmp current{key: "fire_damage"} run function weapons:false_orb_of_dominance/stat/fire_damage/line
execute if data storage weapons:tmp current{key: "air_damage"} run function weapons:false_orb_of_dominance/stat/air_damage/line
execute if data storage weapons:tmp current{key: "fire_damage_raw"} run function weapons:false_orb_of_dominance/stat/fire_damage_raw/line
execute if data storage weapons:tmp current{key: "air_damage_raw"} run function weapons:false_orb_of_dominance/stat/air_damage_raw/line
execute if data storage weapons:tmp current{key: "critical_rate"} run function weapons:false_orb_of_dominance/stat/critical_rate/line
execute if data storage weapons:tmp current{key: "critical_damage_bonus"} run function weapons:false_orb_of_dominance/stat/critical_damage_bonus/line
execute if data storage weapons:tmp current{key: "spell_cost"} run function weapons:false_orb_of_dominance/stat/spell_cost/line
execute if data storage weapons:tmp current{key: "spell_cooldown"} run function weapons:false_orb_of_dominance/stat/spell_cooldown/line
execute if data storage weapons:tmp current{key: "earth_damage"} run function weapons:false_orb_of_dominance/stat/earth_damage/line
execute if data storage weapons:tmp current{key: "earth_damage_raw"} run function weapons:false_orb_of_dominance/stat/earth_damage_raw/line
execute if data storage weapons:tmp current{key: "thunder_damage"} run function weapons:false_orb_of_dominance/stat/thunder_damage/line
execute if data storage weapons:tmp current{key: "thunder_damage_raw"} run function weapons:false_orb_of_dominance/stat/thunder_damage_raw/line
execute if data storage weapons:tmp current{key: "water_damage"} run function weapons:false_orb_of_dominance/stat/water_damage/line
execute if data storage weapons:tmp current{key: "water_damage_raw"} run function weapons:false_orb_of_dominance/stat/water_damage_raw/line
execute if data storage weapons:tmp current{key: "light_damage"} run function weapons:false_orb_of_dominance/stat/light_damage/line
execute if data storage weapons:tmp current{key: "light_damage_raw"} run function weapons:false_orb_of_dominance/stat/light_damage_raw/line
execute if data storage weapons:tmp current{key: "darkness_damage"} run function weapons:false_orb_of_dominance/stat/darkness_damage/line
execute if data storage weapons:tmp current{key: "darkness_damage_raw"} run function weapons:false_orb_of_dominance/stat/darkness_damage_raw/line
execute if data storage weapons:tmp current{key: "attack_speed"} run function weapons:false_orb_of_dominance/stat/attack_speed/line
execute if data storage weapons:tmp current{key: "spell_duration"} run function weapons:false_orb_of_dominance/stat/spell_duration/line
execute if data storage weapons:tmp current{key: "spell_range"} run function weapons:false_orb_of_dominance/stat/spell_range/line
execute if data storage weapons:tmp current{key: "spell_efficiency"} run function weapons:false_orb_of_dominance/stat/spell_efficiency/line
execute if data storage weapons:tmp current{key: "spell_homing"} run function weapons:false_orb_of_dominance/stat/spell_homing/line
execute if data storage weapons:tmp current{key: "max_mana"} run function weapons:false_orb_of_dominance/stat/max_mana/line
execute if data storage weapons:tmp current{key: "mana_steal"} run function weapons:false_orb_of_dominance/stat/mana_steal/line
execute if data storage weapons:tmp current{key: "mana_regen"} run function weapons:false_orb_of_dominance/stat/mana_regen/line
execute if data storage weapons:tmp current{key: "earth_defence"} run function weapons:false_orb_of_dominance/stat/earth_defence/line
execute if data storage weapons:tmp current{key: "thunder_defence"} run function weapons:false_orb_of_dominance/stat/thunder_defence/line
execute if data storage weapons:tmp current{key: "water_defence"} run function weapons:false_orb_of_dominance/stat/water_defence/line
execute if data storage weapons:tmp current{key: "fire_defence"} run function weapons:false_orb_of_dominance/stat/fire_defence/line
execute if data storage weapons:tmp current{key: "air_defence"} run function weapons:false_orb_of_dominance/stat/air_defence/line
execute if data storage weapons:tmp current{key: "light_defence"} run function weapons:false_orb_of_dominance/stat/light_defence/line
execute if data storage weapons:tmp current{key: "darkness_defence"} run function weapons:false_orb_of_dominance/stat/darkness_defence/line
execute if data storage weapons:tmp current{key: "health"} run function weapons:false_orb_of_dominance/stat/health/line
execute if data storage weapons:tmp current{key: "health_regen"} run function weapons:false_orb_of_dominance/stat/health_regen/line
execute if data storage weapons:tmp current{key: "health_regen_raw"} run function weapons:false_orb_of_dominance/stat/health_regen_raw/line
execute if data storage weapons:tmp current{key: "life_steal"} run function weapons:false_orb_of_dominance/stat/life_steal/line
execute if data storage weapons:tmp current{key: "healing_efficiency"} run function weapons:false_orb_of_dominance/stat/healing_efficiency/line
execute if data storage weapons:tmp current.key run data modify storage weapons:tmp text.stat_lines append from storage weapons:tmp line
data remove storage weapons:tmp current
data modify storage weapons:tmp current set from storage weapons:tmp instance.stats[3]
execute if data storage weapons:tmp current{key: "fire_damage"} run function weapons:false_orb_of_dominance/stat/fire_damage/line
execute if data storage weapons:tmp current{key: "air_damage"} run function weapons:false_orb_of_dominance/stat/air_damage/line
execute if data storage weapons:tmp current{key: "fire_damage_raw"} run function weapons:false_orb_of_dominance/stat/fire_damage_raw/line
execute if data storage weapons:tmp current{key: "air_damage_raw"} run function weapons:false_orb_of_dominance/stat/air_damage_raw/line
execute if data storage weapons:tmp current{key: "critical_rate"} run function weapons:false_orb_of_dominance/stat/critical_rate/line
execute if data storage weapons:tmp current{key: "critical_damage_bonus"} run function weapons:false_orb_of_dominance/stat/critical_damage_bonus/line
execute if data storage weapons:tmp current{key: "spell_cost"} run function weapons:false_orb_of_dominance/stat/spell_cost/line
execute if data storage weapons:tmp current{key: "spell_cooldown"} run function weapons:false_orb_of_dominance/stat/spell_cooldown/line
execute if data storage weapons:tmp current{key: "earth_damage"} run function weapons:false_orb_of_dominance/stat/earth_damage/line
execute if data storage weapons:tmp current{key: "earth_damage_raw"} run function weapons:false_orb_of_dominance/stat/earth_damage_raw/line
execute if data storage weapons:tmp current{key: "thunder_damage"} run function weapons:false_orb_of_dominance/stat/thunder_damage/line
execute if data storage weapons:tmp current{key: "thunder_damage_raw"} run function weapons:false_orb_of_dominance/stat/thunder_damage_raw/line
execute if data storage weapons:tmp current{key: "water_damage"} run function weapons:false_orb_of_dominance/stat/water_damage/line
execute if data storage weapons:tmp current{key: "water_damage_raw"} run function weapons:false_orb_of_dominance/stat/water_damage_raw/line
execute if data storage weapons:tmp current{key: "light_damage"} run function weapons:false_orb_of_dominance/stat/light_damage/line
execute if data storage weapons:tmp current{key: "light_damage_raw"} run function weapons:false_orb_of_dominance/stat/light_damage_raw/line
execute if data storage weapons:tmp current{key: "darkness_damage"} run function weapons:false_orb_of_dominance/stat/darkness_damage/line
execute if data storage weapons:tmp current{key: "darkness_damage_raw"} run function weapons:false_orb_of_dominance/stat/darkness_damage_raw/line
execute if data storage weapons:tmp current{key: "attack_speed"} run function weapons:false_orb_of_dominance/stat/attack_speed/line
execute if data storage weapons:tmp current{key: "spell_duration"} run function weapons:false_orb_of_dominance/stat/spell_duration/line
execute if data storage weapons:tmp current{key: "spell_range"} run function weapons:false_orb_of_dominance/stat/spell_range/line
execute if data storage weapons:tmp current{key: "spell_efficiency"} run function weapons:false_orb_of_dominance/stat/spell_efficiency/line
execute if data storage weapons:tmp current{key: "spell_homing"} run function weapons:false_orb_of_dominance/stat/spell_homing/line
execute if data storage weapons:tmp current{key: "max_mana"} run function weapons:false_orb_of_dominance/stat/max_mana/line
execute if data storage weapons:tmp current{key: "mana_steal"} run function weapons:false_orb_of_dominance/stat/mana_steal/line
execute if data storage weapons:tmp current{key: "mana_regen"} run function weapons:false_orb_of_dominance/stat/mana_regen/line
execute if data storage weapons:tmp current{key: "earth_defence"} run function weapons:false_orb_of_dominance/stat/earth_defence/line
execute if data storage weapons:tmp current{key: "thunder_defence"} run function weapons:false_orb_of_dominance/stat/thunder_defence/line
execute if data storage weapons:tmp current{key: "water_defence"} run function weapons:false_orb_of_dominance/stat/water_defence/line
execute if data storage weapons:tmp current{key: "fire_defence"} run function weapons:false_orb_of_dominance/stat/fire_defence/line
execute if data storage weapons:tmp current{key: "air_defence"} run function weapons:false_orb_of_dominance/stat/air_defence/line
execute if data storage weapons:tmp current{key: "light_defence"} run function weapons:false_orb_of_dominance/stat/light_defence/line
execute if data storage weapons:tmp current{key: "darkness_defence"} run function weapons:false_orb_of_dominance/stat/darkness_defence/line
execute if data storage weapons:tmp current{key: "health"} run function weapons:false_orb_of_dominance/stat/health/line
execute if data storage weapons:tmp current{key: "health_regen"} run function weapons:false_orb_of_dominance/stat/health_regen/line
execute if data storage weapons:tmp current{key: "health_regen_raw"} run function weapons:false_orb_of_dominance/stat/health_regen_raw/line
execute if data storage weapons:tmp current{key: "life_steal"} run function weapons:false_orb_of_dominance/stat/life_steal/line
execute if data storage weapons:tmp current{key: "healing_efficiency"} run function weapons:false_orb_of_dominance/stat/healing_efficiency/line
execute if data storage weapons:tmp current.key run data modify storage weapons:tmp text.stat_lines append from storage weapons:tmp line
data remove storage weapons:tmp current
data modify storage weapons:tmp current set from storage weapons:tmp instance.stats[4]
execute if data storage weapons:tmp current{key: "fire_damage"} run function weapons:false_orb_of_dominance/stat/fire_damage/line
execute if data storage weapons:tmp current{key: "air_damage"} run function weapons:false_orb_of_dominance/stat/air_damage/line
execute if data storage weapons:tmp current{key: "fire_damage_raw"} run function weapons:false_orb_of_dominance/stat/fire_damage_raw/line
execute if data storage weapons:tmp current{key: "air_damage_raw"} run function weapons:false_orb_of_dominance/stat/air_damage_raw/line
execute if data storage weapons:tmp current{key: "critical_rate"} run function weapons:false_orb_of_dominance/stat/critical_rate/line
execute if data storage weapons:tmp current{key: "critical_damage_bonus"} run function weapons:false_orb_of_dominance/stat/critical_damage_bonus/line
execute if data storage weapons:tmp current{key: "spell_cost"} run function weapons:false_orb_of_dominance/stat/spell_cost/line
execute if data storage weapons:tmp current{key: "spell_cooldown"} run function weapons:false_orb_of_dominance/stat/spell_cooldown/line
execute if data storage weapons:tmp current{key: "earth_damage"} run function weapons:false_orb_of_dominance/stat/earth_damage/line
execute if data storage weapons:tmp current{key: "earth_damage_raw"} run function weapons:false_orb_of_dominance/stat/earth_damage_raw/line
execute if data storage weapons:tmp current{key: "thunder_damage"} run function weapons:false_orb_of_dominance/stat/thunder_damage/line
execute if data storage weapons:tmp current{key: "thunder_damage_raw"} run function weapons:false_orb_of_dominance/stat/thunder_damage_raw/line
execute if data storage weapons:tmp current{key: "water_damage"} run function weapons:false_orb_of_dominance/stat/water_damage/line
execute if data storage weapons:tmp current{key: "water_damage_raw"} run function weapons:false_orb_of_dominance/stat/water_damage_raw/line
execute if data storage weapons:tmp current{key: "light_damage"} run function weapons:false_orb_of_dominance/stat/light_damage/line
execute if data storage weapons:tmp current{key: "light_damage_raw"} run function weapons:false_orb_of_dominance/stat/light_damage_raw/line
execute if data storage weapons:tmp current{key: "darkness_damage"} run function weapons:false_orb_of_dominance/stat/darkness_damage/line
execute if data storage weapons:tmp current{key: "darkness_damage_raw"} run function weapons:false_orb_of_dominance/stat/darkness_damage_raw/line
execute if data storage weapons:tmp current{key: "attack_speed"} run function weapons:false_orb_of_dominance/stat/attack_speed/line
execute if data storage weapons:tmp current{key: "spell_duration"} run function weapons:false_orb_of_dominance/stat/spell_duration/line
execute if data storage weapons:tmp current{key: "spell_range"} run function weapons:false_orb_of_dominance/stat/spell_range/line
execute if data storage weapons:tmp current{key: "spell_efficiency"} run function weapons:false_orb_of_dominance/stat/spell_efficiency/line
execute if data storage weapons:tmp current{key: "spell_homing"} run function weapons:false_orb_of_dominance/stat/spell_homing/line
execute if data storage weapons:tmp current{key: "max_mana"} run function weapons:false_orb_of_dominance/stat/max_mana/line
execute if data storage weapons:tmp current{key: "mana_steal"} run function weapons:false_orb_of_dominance/stat/mana_steal/line
execute if data storage weapons:tmp current{key: "mana_regen"} run function weapons:false_orb_of_dominance/stat/mana_regen/line
execute if data storage weapons:tmp current{key: "earth_defence"} run function weapons:false_orb_of_dominance/stat/earth_defence/line
execute if data storage weapons:tmp current{key: "thunder_defence"} run function weapons:false_orb_of_dominance/stat/thunder_defence/line
execute if data storage weapons:tmp current{key: "water_defence"} run function weapons:false_orb_of_dominance/stat/water_defence/line
execute if data storage weapons:tmp current{key: "fire_defence"} run function weapons:false_orb_of_dominance/stat/fire_defence/line
execute if data storage weapons:tmp current{key: "air_defence"} run function weapons:false_orb_of_dominance/stat/air_defence/line
execute if data storage weapons:tmp current{key: "light_defence"} run function weapons:false_orb_of_dominance/stat/light_defence/line
execute if data storage weapons:tmp current{key: "darkness_defence"} run function weapons:false_orb_of_dominance/stat/darkness_defence/line
execute if data storage weapons:tmp current{key: "health"} run function weapons:false_orb_of_dominance/stat/health/line
execute if data storage weapons:tmp current{key: "health_regen"} run function weapons:false_orb_of_dominance/stat/health_regen/line
execute if data storage weapons:tmp current{key: "health_regen_raw"} run function weapons:false_orb_of_dominance/stat/health_regen_raw/line
execute if data storage weapons:tmp current{key: "life_steal"} run function weapons:false_orb_of_dominance/stat/life_steal/line
execute if data storage weapons:tmp current{key: "healing_efficiency"} run function weapons:false_orb_of_dominance/stat/healing_efficiency/line
execute if data storage weapons:tmp current.key run data modify storage weapons:tmp text.stat_lines append from storage weapons:tmp line
data remove storage weapons:tmp current
data modify storage weapons:tmp current set from storage weapons:tmp instance.stats[5]
execute if data storage weapons:tmp current{key: "fire_damage"} run function weapons:false_orb_of_dominance/stat/fire_damage/line
execute if data storage weapons:tmp current{key: "air_damage"} run function weapons:false_orb_of_dominance/stat/air_damage/line
execute if data storage weapons:tmp current{key: "fire_damage_raw"} run function weapons:false_orb_of_dominance/stat/fire_damage_raw/line
execute if data storage weapons:tmp current{key: "air_damage_raw"} run function weapons:false_orb_of_dominance/stat/air_damage_raw/line
execute if data storage weapons:tmp current{key: "critical_rate"} run function weapons:false_orb_of_dominance/stat/critical_rate/line
execute if data storage weapons:tmp current{key: "critical_damage_bonus"} run function weapons:false_orb_of_dominance/stat/critical_damage_bonus/line
execute if data storage weapons:tmp current{key: "spell_cost"} run function weapons:false_orb_of_dominance/stat/spell_cost/line
execute if data storage weapons:tmp current{key: "spell_cooldown"} run function weapons:false_orb_of_dominance/stat/spell_cooldown/line
execute if data storage weapons:tmp current{key: "earth_damage"} run function weapons:false_orb_of_dominance/stat/earth_damage/line
execute if data storage weapons:tmp current{key: "earth_damage_raw"} run function weapons:false_orb_of_dominance/stat/earth_damage_raw/line
execute if data storage weapons:tmp current{key: "thunder_damage"} run function weapons:false_orb_of_dominance/stat/thunder_damage/line
execute if data storage weapons:tmp current{key: "thunder_damage_raw"} run function weapons:false_orb_of_dominance/stat/thunder_damage_raw/line
execute if data storage weapons:tmp current{key: "water_damage"} run function weapons:false_orb_of_dominance/stat/water_damage/line
execute if data storage weapons:tmp current{key: "water_damage_raw"} run function weapons:false_orb_of_dominance/stat/water_damage_raw/line
execute if data storage weapons:tmp current{key: "light_damage"} run function weapons:false_orb_of_dominance/stat/light_damage/line
execute if data storage weapons:tmp current{key: "light_damage_raw"} run function weapons:false_orb_of_dominance/stat/light_damage_raw/line
execute if data storage weapons:tmp current{key: "darkness_damage"} run function weapons:false_orb_of_dominance/stat/darkness_damage/line
execute if data storage weapons:tmp current{key: "darkness_damage_raw"} run function weapons:false_orb_of_dominance/stat/darkness_damage_raw/line
execute if data storage weapons:tmp current{key: "attack_speed"} run function weapons:false_orb_of_dominance/stat/attack_speed/line
execute if data storage weapons:tmp current{key: "spell_duration"} run function weapons:false_orb_of_dominance/stat/spell_duration/line
execute if data storage weapons:tmp current{key: "spell_range"} run function weapons:false_orb_of_dominance/stat/spell_range/line
execute if data storage weapons:tmp current{key: "spell_efficiency"} run function weapons:false_orb_of_dominance/stat/spell_efficiency/line
execute if data storage weapons:tmp current{key: "spell_homing"} run function weapons:false_orb_of_dominance/stat/spell_homing/line
execute if data storage weapons:tmp current{key: "max_mana"} run function weapons:false_orb_of_dominance/stat/max_mana/line
execute if data storage weapons:tmp current{key: "mana_steal"} run function weapons:false_orb_of_dominance/stat/mana_steal/line
execute if data storage weapons:tmp current{key: "mana_regen"} run function weapons:false_orb_of_dominance/stat/mana_regen/line
execute if data storage weapons:tmp current{key: "earth_defence"} run function weapons:false_orb_of_dominance/stat/earth_defence/line
execute if data storage weapons:tmp current{key: "thunder_defence"} run function weapons:false_orb_of_dominance/stat/thunder_defence/line
execute if data storage weapons:tmp current{key: "water_defence"} run function weapons:false_orb_of_dominance/stat/water_defence/line
execute if data storage weapons:tmp current{key: "fire_defence"} run function weapons:false_orb_of_dominance/stat/fire_defence/line
execute if data storage weapons:tmp current{key: "air_defence"} run function weapons:false_orb_of_dominance/stat/air_defence/line
execute if data storage weapons:tmp current{key: "light_defence"} run function weapons:false_orb_of_dominance/stat/light_defence/line
execute if data storage weapons:tmp current{key: "darkness_defence"} run function weapons:false_orb_of_dominance/stat/darkness_defence/line
execute if data storage weapons:tmp current{key: "health"} run function weapons:false_orb_of_dominance/stat/health/line
execute if data storage weapons:tmp current{key: "health_regen"} run function weapons:false_orb_of_dominance/stat/health_regen/line
execute if data storage weapons:tmp current{key: "health_regen_raw"} run function weapons:false_orb_of_dominance/stat/health_regen_raw/line
execute if data storage weapons:tmp current{key: "life_steal"} run function weapons:false_orb_of_dominance/stat/life_steal/line
execute if data storage weapons:tmp current{key: "healing_efficiency"} run function weapons:false_orb_of_dominance/stat/healing_efficiency/line
execute if data storage weapons:tmp current.key run data modify storage weapons:tmp text.stat_lines append from storage weapons:tmp line
data remove storage weapons:tmp current
data modify storage weapons:tmp current set from storage weapons:tmp instance.stats[6]
execute if data storage weapons:tmp current{key: "fire_damage"} run function weapons:false_orb_of_dominance/stat/fire_damage/line
execute if data storage weapons:tmp current{key: "air_damage"} run function weapons:false_orb_of_dominance/stat/air_damage/line
execute if data storage weapons:tmp current{key: "fire_damage_raw"} run function weapons:false_orb_of_dominance/stat/fire_damage_raw/line
execute if data storage weapons:tmp current{key: "air_damage_raw"} run function weapons:false_orb_of_dominance/stat/air_damage_raw/line
execute if data storage weapons:tmp current{key: "critical_rate"} run function weapons:false_orb_of_dominance/stat/critical_rate/line
execute if data storage weapons:tmp current{key: "critical_damage_bonus"} run function weapons:false_orb_of_dominance/stat/critical_damage_bonus/line
execute if data storage weapons:tmp current{key: "spell_cost"} run function weapons:false_orb_of_dominance/stat/spell_cost/line
execute if data storage weapons:tmp current{key: "spell_cooldown"} run function weapons:false_orb_of_dominance/stat/spell_cooldown/line
execute if data storage weapons:tmp current{key: "earth_damage"} run function weapons:false_orb_of_dominance/stat/earth_damage/line
execute if data storage weapons:tmp current{key: "earth_damage_raw"} run function weapons:false_orb_of_dominance/stat/earth_damage_raw/line
execute if data storage weapons:tmp current{key: "thunder_damage"} run function weapons:false_orb_of_dominance/stat/thunder_damage/line
execute if data storage weapons:tmp current{key: "thunder_damage_raw"} run function weapons:false_orb_of_dominance/stat/thunder_damage_raw/line
execute if data storage weapons:tmp current{key: "water_damage"} run function weapons:false_orb_of_dominance/stat/water_damage/line
execute if data storage weapons:tmp current{key: "water_damage_raw"} run function weapons:false_orb_of_dominance/stat/water_damage_raw/line
execute if data storage weapons:tmp current{key: "light_damage"} run function weapons:false_orb_of_dominance/stat/light_damage/line
execute if data storage weapons:tmp current{key: "light_damage_raw"} run function weapons:false_orb_of_dominance/stat/light_damage_raw/line
execute if data storage weapons:tmp current{key: "darkness_damage"} run function weapons:false_orb_of_dominance/stat/darkness_damage/line
execute if data storage weapons:tmp current{key: "darkness_damage_raw"} run function weapons:false_orb_of_dominance/stat/darkness_damage_raw/line
execute if data storage weapons:tmp current{key: "attack_speed"} run function weapons:false_orb_of_dominance/stat/attack_speed/line
execute if data storage weapons:tmp current{key: "spell_duration"} run function weapons:false_orb_of_dominance/stat/spell_duration/line
execute if data storage weapons:tmp current{key: "spell_range"} run function weapons:false_orb_of_dominance/stat/spell_range/line
execute if data storage weapons:tmp current{key: "spell_efficiency"} run function weapons:false_orb_of_dominance/stat/spell_efficiency/line
execute if data storage weapons:tmp current{key: "spell_homing"} run function weapons:false_orb_of_dominance/stat/spell_homing/line
execute if data storage weapons:tmp current{key: "max_mana"} run function weapons:false_orb_of_dominance/stat/max_mana/line
execute if data storage weapons:tmp current{key: "mana_steal"} run function weapons:false_orb_of_dominance/stat/mana_steal/line
execute if data storage weapons:tmp current{key: "mana_regen"} run function weapons:false_orb_of_dominance/stat/mana_regen/line
execute if data storage weapons:tmp current{key: "earth_defence"} run function weapons:false_orb_of_dominance/stat/earth_defence/line
execute if data storage weapons:tmp current{key: "thunder_defence"} run function weapons:false_orb_of_dominance/stat/thunder_defence/line
execute if data storage weapons:tmp current{key: "water_defence"} run function weapons:false_orb_of_dominance/stat/water_defence/line
execute if data storage weapons:tmp current{key: "fire_defence"} run function weapons:false_orb_of_dominance/stat/fire_defence/line
execute if data storage weapons:tmp current{key: "air_defence"} run function weapons:false_orb_of_dominance/stat/air_defence/line
execute if data storage weapons:tmp current{key: "light_defence"} run function weapons:false_orb_of_dominance/stat/light_defence/line
execute if data storage weapons:tmp current{key: "darkness_defence"} run function weapons:false_orb_of_dominance/stat/darkness_defence/line
execute if data storage weapons:tmp current{key: "health"} run function weapons:false_orb_of_dominance/stat/health/line
execute if data storage weapons:tmp current{key: "health_regen"} run function weapons:false_orb_of_dominance/stat/health_regen/line
execute if data storage weapons:tmp current{key: "health_regen_raw"} run function weapons:false_orb_of_dominance/stat/health_regen_raw/line
execute if data storage weapons:tmp current{key: "life_steal"} run function weapons:false_orb_of_dominance/stat/life_steal/line
execute if data storage weapons:tmp current{key: "healing_efficiency"} run function weapons:false_orb_of_dominance/stat/healing_efficiency/line
execute if data storage weapons:tmp current.key run data modify storage weapons:tmp text.stat_lines append from storage weapons:tmp line
data modify storage weapons:tmp stat_count set value 0
execute store result storage weapons:tmp stat_count int 1 run execute if data storage weapons:tmp instance.stats[].key
