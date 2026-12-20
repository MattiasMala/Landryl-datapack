scoreboard players set #mask weapons.calc 0
execute if data storage weapons:tmp instance.element.earth run scoreboard players add #mask weapons.calc 1
execute if data storage weapons:tmp instance.element.thunder run scoreboard players add #mask weapons.calc 2
execute if data storage weapons:tmp instance.element.water run scoreboard players add #mask weapons.calc 4
execute if data storage weapons:tmp instance.element.fire run scoreboard players add #mask weapons.calc 8
execute if data storage weapons:tmp instance.element.air run scoreboard players add #mask weapons.calc 16
execute if data storage weapons:tmp instance.element.light run scoreboard players add #mask weapons.calc 32
execute if data storage weapons:tmp instance.element.darkness run scoreboard players add #mask weapons.calc 64
execute if data storage weapons:tmp instance.element.elemental run scoreboard players add #mask weapons.calc 128
execute store result storage weapons:tmp info_args.mask int 1 run scoreboard players get #mask weapons.calc
function weapons:text/pill with storage weapons:tmp info_args
execute if data storage weapons:tmp text.elements.extra[0] run data modify storage weapons:tmp text.elements.extra[0].color set value "#FFFFC4"
data modify storage weapons:tmp skill_points set value 28
function weapons:umbral_greaves/skill/agility
data modify storage weapons:tmp text.skill_0 set from storage weapons:tmp line
data modify storage weapons:tmp text.skill_1 set value {text: "", extra: [{text: "Secondary: not chosen", font: "minecraft:language/landryl", color: "#5C5C5C"}]}
data modify storage weapons:tmp skill_points set value 20
execute if data storage weapons:tmp instance.skills{secondary: "strength"} run function weapons:umbral_greaves/texts/nested_execute_0
execute if data storage weapons:tmp instance.skills{secondary: "dexterity"} run function weapons:umbral_greaves/texts/nested_execute_1
execute if data storage weapons:tmp instance.skills{secondary: "intelligence"} run function weapons:umbral_greaves/texts/nested_execute_2
execute if data storage weapons:tmp instance.skills{secondary: "defence"} run function weapons:umbral_greaves/texts/nested_execute_3
execute if data storage weapons:tmp instance.skills{secondary: "agility"} run function weapons:umbral_greaves/texts/nested_execute_4
data modify storage weapons:tmp text.skill_2 set value {text: "", extra: [{text: "Secondary: not chosen", font: "minecraft:language/landryl", color: "#5C5C5C"}]}
data modify storage weapons:tmp skill_points set from storage weapons:tmp instance.skills.tertiary_points
execute if data storage weapons:tmp instance.skills{tertiary: "strength"} run function weapons:umbral_greaves/texts/nested_execute_5
execute if data storage weapons:tmp instance.skills{tertiary: "dexterity"} run function weapons:umbral_greaves/texts/nested_execute_6
execute if data storage weapons:tmp instance.skills{tertiary: "intelligence"} run function weapons:umbral_greaves/texts/nested_execute_7
execute if data storage weapons:tmp instance.skills{tertiary: "defence"} run function weapons:umbral_greaves/texts/nested_execute_8
execute if data storage weapons:tmp instance.skills{tertiary: "agility"} run function weapons:umbral_greaves/texts/nested_execute_9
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
execute if data storage weapons:tmp current{key: "darkness_damage"} run function weapons:umbral_greaves/stat/darkness_damage/line
execute if data storage weapons:tmp current{key: "darkness_damage_raw"} run function weapons:umbral_greaves/stat/darkness_damage_raw/line
execute if data storage weapons:tmp current{key: "critical_damage_bonus"} run function weapons:umbral_greaves/stat/critical_damage_bonus/line
execute if data storage weapons:tmp current{key: "spell_cooldown"} run function weapons:umbral_greaves/stat/spell_cooldown/line
execute if data storage weapons:tmp current{key: "earth_damage"} run function weapons:umbral_greaves/stat/earth_damage/line
execute if data storage weapons:tmp current{key: "earth_damage_raw"} run function weapons:umbral_greaves/stat/earth_damage_raw/line
execute if data storage weapons:tmp current{key: "thunder_damage"} run function weapons:umbral_greaves/stat/thunder_damage/line
execute if data storage weapons:tmp current{key: "thunder_damage_raw"} run function weapons:umbral_greaves/stat/thunder_damage_raw/line
execute if data storage weapons:tmp current{key: "water_damage"} run function weapons:umbral_greaves/stat/water_damage/line
execute if data storage weapons:tmp current{key: "water_damage_raw"} run function weapons:umbral_greaves/stat/water_damage_raw/line
execute if data storage weapons:tmp current{key: "fire_damage"} run function weapons:umbral_greaves/stat/fire_damage/line
execute if data storage weapons:tmp current{key: "fire_damage_raw"} run function weapons:umbral_greaves/stat/fire_damage_raw/line
execute if data storage weapons:tmp current{key: "air_damage"} run function weapons:umbral_greaves/stat/air_damage/line
execute if data storage weapons:tmp current{key: "air_damage_raw"} run function weapons:umbral_greaves/stat/air_damage_raw/line
execute if data storage weapons:tmp current{key: "light_damage"} run function weapons:umbral_greaves/stat/light_damage/line
execute if data storage weapons:tmp current{key: "light_damage_raw"} run function weapons:umbral_greaves/stat/light_damage_raw/line
execute if data storage weapons:tmp current{key: "attack_speed"} run function weapons:umbral_greaves/stat/attack_speed/line
execute if data storage weapons:tmp current{key: "critical_rate"} run function weapons:umbral_greaves/stat/critical_rate/line
execute if data storage weapons:tmp current{key: "spell_cost"} run function weapons:umbral_greaves/stat/spell_cost/line
execute if data storage weapons:tmp current{key: "spell_duration"} run function weapons:umbral_greaves/stat/spell_duration/line
execute if data storage weapons:tmp current{key: "spell_range"} run function weapons:umbral_greaves/stat/spell_range/line
execute if data storage weapons:tmp current{key: "spell_efficiency"} run function weapons:umbral_greaves/stat/spell_efficiency/line
execute if data storage weapons:tmp current{key: "spell_homing"} run function weapons:umbral_greaves/stat/spell_homing/line
execute if data storage weapons:tmp current{key: "max_mana"} run function weapons:umbral_greaves/stat/max_mana/line
execute if data storage weapons:tmp current{key: "mana_steal"} run function weapons:umbral_greaves/stat/mana_steal/line
execute if data storage weapons:tmp current{key: "mana_regen"} run function weapons:umbral_greaves/stat/mana_regen/line
execute if data storage weapons:tmp current{key: "earth_defence"} run function weapons:umbral_greaves/stat/earth_defence/line
execute if data storage weapons:tmp current{key: "thunder_defence"} run function weapons:umbral_greaves/stat/thunder_defence/line
execute if data storage weapons:tmp current{key: "water_defence"} run function weapons:umbral_greaves/stat/water_defence/line
execute if data storage weapons:tmp current{key: "fire_defence"} run function weapons:umbral_greaves/stat/fire_defence/line
execute if data storage weapons:tmp current{key: "air_defence"} run function weapons:umbral_greaves/stat/air_defence/line
execute if data storage weapons:tmp current{key: "light_defence"} run function weapons:umbral_greaves/stat/light_defence/line
execute if data storage weapons:tmp current{key: "darkness_defence"} run function weapons:umbral_greaves/stat/darkness_defence/line
execute if data storage weapons:tmp current{key: "health"} run function weapons:umbral_greaves/stat/health/line
execute if data storage weapons:tmp current{key: "health_regen"} run function weapons:umbral_greaves/stat/health_regen/line
execute if data storage weapons:tmp current{key: "health_regen_raw"} run function weapons:umbral_greaves/stat/health_regen_raw/line
execute if data storage weapons:tmp current{key: "life_steal"} run function weapons:umbral_greaves/stat/life_steal/line
execute if data storage weapons:tmp current{key: "healing_efficiency"} run function weapons:umbral_greaves/stat/healing_efficiency/line
execute if data storage weapons:tmp current.key run data modify storage weapons:tmp text.stat_lines append from storage weapons:tmp line
data remove storage weapons:tmp current
data modify storage weapons:tmp current set from storage weapons:tmp instance.stats[1]
execute if data storage weapons:tmp current{key: "darkness_damage"} run function weapons:umbral_greaves/stat/darkness_damage/line
execute if data storage weapons:tmp current{key: "darkness_damage_raw"} run function weapons:umbral_greaves/stat/darkness_damage_raw/line
execute if data storage weapons:tmp current{key: "critical_damage_bonus"} run function weapons:umbral_greaves/stat/critical_damage_bonus/line
execute if data storage weapons:tmp current{key: "spell_cooldown"} run function weapons:umbral_greaves/stat/spell_cooldown/line
execute if data storage weapons:tmp current{key: "earth_damage"} run function weapons:umbral_greaves/stat/earth_damage/line
execute if data storage weapons:tmp current{key: "earth_damage_raw"} run function weapons:umbral_greaves/stat/earth_damage_raw/line
execute if data storage weapons:tmp current{key: "thunder_damage"} run function weapons:umbral_greaves/stat/thunder_damage/line
execute if data storage weapons:tmp current{key: "thunder_damage_raw"} run function weapons:umbral_greaves/stat/thunder_damage_raw/line
execute if data storage weapons:tmp current{key: "water_damage"} run function weapons:umbral_greaves/stat/water_damage/line
execute if data storage weapons:tmp current{key: "water_damage_raw"} run function weapons:umbral_greaves/stat/water_damage_raw/line
execute if data storage weapons:tmp current{key: "fire_damage"} run function weapons:umbral_greaves/stat/fire_damage/line
execute if data storage weapons:tmp current{key: "fire_damage_raw"} run function weapons:umbral_greaves/stat/fire_damage_raw/line
execute if data storage weapons:tmp current{key: "air_damage"} run function weapons:umbral_greaves/stat/air_damage/line
execute if data storage weapons:tmp current{key: "air_damage_raw"} run function weapons:umbral_greaves/stat/air_damage_raw/line
execute if data storage weapons:tmp current{key: "light_damage"} run function weapons:umbral_greaves/stat/light_damage/line
execute if data storage weapons:tmp current{key: "light_damage_raw"} run function weapons:umbral_greaves/stat/light_damage_raw/line
execute if data storage weapons:tmp current{key: "attack_speed"} run function weapons:umbral_greaves/stat/attack_speed/line
execute if data storage weapons:tmp current{key: "critical_rate"} run function weapons:umbral_greaves/stat/critical_rate/line
execute if data storage weapons:tmp current{key: "spell_cost"} run function weapons:umbral_greaves/stat/spell_cost/line
execute if data storage weapons:tmp current{key: "spell_duration"} run function weapons:umbral_greaves/stat/spell_duration/line
execute if data storage weapons:tmp current{key: "spell_range"} run function weapons:umbral_greaves/stat/spell_range/line
execute if data storage weapons:tmp current{key: "spell_efficiency"} run function weapons:umbral_greaves/stat/spell_efficiency/line
execute if data storage weapons:tmp current{key: "spell_homing"} run function weapons:umbral_greaves/stat/spell_homing/line
execute if data storage weapons:tmp current{key: "max_mana"} run function weapons:umbral_greaves/stat/max_mana/line
execute if data storage weapons:tmp current{key: "mana_steal"} run function weapons:umbral_greaves/stat/mana_steal/line
execute if data storage weapons:tmp current{key: "mana_regen"} run function weapons:umbral_greaves/stat/mana_regen/line
execute if data storage weapons:tmp current{key: "earth_defence"} run function weapons:umbral_greaves/stat/earth_defence/line
execute if data storage weapons:tmp current{key: "thunder_defence"} run function weapons:umbral_greaves/stat/thunder_defence/line
execute if data storage weapons:tmp current{key: "water_defence"} run function weapons:umbral_greaves/stat/water_defence/line
execute if data storage weapons:tmp current{key: "fire_defence"} run function weapons:umbral_greaves/stat/fire_defence/line
execute if data storage weapons:tmp current{key: "air_defence"} run function weapons:umbral_greaves/stat/air_defence/line
execute if data storage weapons:tmp current{key: "light_defence"} run function weapons:umbral_greaves/stat/light_defence/line
execute if data storage weapons:tmp current{key: "darkness_defence"} run function weapons:umbral_greaves/stat/darkness_defence/line
execute if data storage weapons:tmp current{key: "health"} run function weapons:umbral_greaves/stat/health/line
execute if data storage weapons:tmp current{key: "health_regen"} run function weapons:umbral_greaves/stat/health_regen/line
execute if data storage weapons:tmp current{key: "health_regen_raw"} run function weapons:umbral_greaves/stat/health_regen_raw/line
execute if data storage weapons:tmp current{key: "life_steal"} run function weapons:umbral_greaves/stat/life_steal/line
execute if data storage weapons:tmp current{key: "healing_efficiency"} run function weapons:umbral_greaves/stat/healing_efficiency/line
execute if data storage weapons:tmp current.key run data modify storage weapons:tmp text.stat_lines append from storage weapons:tmp line
data remove storage weapons:tmp current
data modify storage weapons:tmp current set from storage weapons:tmp instance.stats[2]
execute if data storage weapons:tmp current{key: "darkness_damage"} run function weapons:umbral_greaves/stat/darkness_damage/line
execute if data storage weapons:tmp current{key: "darkness_damage_raw"} run function weapons:umbral_greaves/stat/darkness_damage_raw/line
execute if data storage weapons:tmp current{key: "critical_damage_bonus"} run function weapons:umbral_greaves/stat/critical_damage_bonus/line
execute if data storage weapons:tmp current{key: "spell_cooldown"} run function weapons:umbral_greaves/stat/spell_cooldown/line
execute if data storage weapons:tmp current{key: "earth_damage"} run function weapons:umbral_greaves/stat/earth_damage/line
execute if data storage weapons:tmp current{key: "earth_damage_raw"} run function weapons:umbral_greaves/stat/earth_damage_raw/line
execute if data storage weapons:tmp current{key: "thunder_damage"} run function weapons:umbral_greaves/stat/thunder_damage/line
execute if data storage weapons:tmp current{key: "thunder_damage_raw"} run function weapons:umbral_greaves/stat/thunder_damage_raw/line
execute if data storage weapons:tmp current{key: "water_damage"} run function weapons:umbral_greaves/stat/water_damage/line
execute if data storage weapons:tmp current{key: "water_damage_raw"} run function weapons:umbral_greaves/stat/water_damage_raw/line
execute if data storage weapons:tmp current{key: "fire_damage"} run function weapons:umbral_greaves/stat/fire_damage/line
execute if data storage weapons:tmp current{key: "fire_damage_raw"} run function weapons:umbral_greaves/stat/fire_damage_raw/line
execute if data storage weapons:tmp current{key: "air_damage"} run function weapons:umbral_greaves/stat/air_damage/line
execute if data storage weapons:tmp current{key: "air_damage_raw"} run function weapons:umbral_greaves/stat/air_damage_raw/line
execute if data storage weapons:tmp current{key: "light_damage"} run function weapons:umbral_greaves/stat/light_damage/line
execute if data storage weapons:tmp current{key: "light_damage_raw"} run function weapons:umbral_greaves/stat/light_damage_raw/line
execute if data storage weapons:tmp current{key: "attack_speed"} run function weapons:umbral_greaves/stat/attack_speed/line
execute if data storage weapons:tmp current{key: "critical_rate"} run function weapons:umbral_greaves/stat/critical_rate/line
execute if data storage weapons:tmp current{key: "spell_cost"} run function weapons:umbral_greaves/stat/spell_cost/line
execute if data storage weapons:tmp current{key: "spell_duration"} run function weapons:umbral_greaves/stat/spell_duration/line
execute if data storage weapons:tmp current{key: "spell_range"} run function weapons:umbral_greaves/stat/spell_range/line
execute if data storage weapons:tmp current{key: "spell_efficiency"} run function weapons:umbral_greaves/stat/spell_efficiency/line
execute if data storage weapons:tmp current{key: "spell_homing"} run function weapons:umbral_greaves/stat/spell_homing/line
execute if data storage weapons:tmp current{key: "max_mana"} run function weapons:umbral_greaves/stat/max_mana/line
execute if data storage weapons:tmp current{key: "mana_steal"} run function weapons:umbral_greaves/stat/mana_steal/line
execute if data storage weapons:tmp current{key: "mana_regen"} run function weapons:umbral_greaves/stat/mana_regen/line
execute if data storage weapons:tmp current{key: "earth_defence"} run function weapons:umbral_greaves/stat/earth_defence/line
execute if data storage weapons:tmp current{key: "thunder_defence"} run function weapons:umbral_greaves/stat/thunder_defence/line
execute if data storage weapons:tmp current{key: "water_defence"} run function weapons:umbral_greaves/stat/water_defence/line
execute if data storage weapons:tmp current{key: "fire_defence"} run function weapons:umbral_greaves/stat/fire_defence/line
execute if data storage weapons:tmp current{key: "air_defence"} run function weapons:umbral_greaves/stat/air_defence/line
execute if data storage weapons:tmp current{key: "light_defence"} run function weapons:umbral_greaves/stat/light_defence/line
execute if data storage weapons:tmp current{key: "darkness_defence"} run function weapons:umbral_greaves/stat/darkness_defence/line
execute if data storage weapons:tmp current{key: "health"} run function weapons:umbral_greaves/stat/health/line
execute if data storage weapons:tmp current{key: "health_regen"} run function weapons:umbral_greaves/stat/health_regen/line
execute if data storage weapons:tmp current{key: "health_regen_raw"} run function weapons:umbral_greaves/stat/health_regen_raw/line
execute if data storage weapons:tmp current{key: "life_steal"} run function weapons:umbral_greaves/stat/life_steal/line
execute if data storage weapons:tmp current{key: "healing_efficiency"} run function weapons:umbral_greaves/stat/healing_efficiency/line
execute if data storage weapons:tmp current.key run data modify storage weapons:tmp text.stat_lines append from storage weapons:tmp line
data remove storage weapons:tmp current
data modify storage weapons:tmp current set from storage weapons:tmp instance.stats[3]
execute if data storage weapons:tmp current{key: "darkness_damage"} run function weapons:umbral_greaves/stat/darkness_damage/line
execute if data storage weapons:tmp current{key: "darkness_damage_raw"} run function weapons:umbral_greaves/stat/darkness_damage_raw/line
execute if data storage weapons:tmp current{key: "critical_damage_bonus"} run function weapons:umbral_greaves/stat/critical_damage_bonus/line
execute if data storage weapons:tmp current{key: "spell_cooldown"} run function weapons:umbral_greaves/stat/spell_cooldown/line
execute if data storage weapons:tmp current{key: "earth_damage"} run function weapons:umbral_greaves/stat/earth_damage/line
execute if data storage weapons:tmp current{key: "earth_damage_raw"} run function weapons:umbral_greaves/stat/earth_damage_raw/line
execute if data storage weapons:tmp current{key: "thunder_damage"} run function weapons:umbral_greaves/stat/thunder_damage/line
execute if data storage weapons:tmp current{key: "thunder_damage_raw"} run function weapons:umbral_greaves/stat/thunder_damage_raw/line
execute if data storage weapons:tmp current{key: "water_damage"} run function weapons:umbral_greaves/stat/water_damage/line
execute if data storage weapons:tmp current{key: "water_damage_raw"} run function weapons:umbral_greaves/stat/water_damage_raw/line
execute if data storage weapons:tmp current{key: "fire_damage"} run function weapons:umbral_greaves/stat/fire_damage/line
execute if data storage weapons:tmp current{key: "fire_damage_raw"} run function weapons:umbral_greaves/stat/fire_damage_raw/line
execute if data storage weapons:tmp current{key: "air_damage"} run function weapons:umbral_greaves/stat/air_damage/line
execute if data storage weapons:tmp current{key: "air_damage_raw"} run function weapons:umbral_greaves/stat/air_damage_raw/line
execute if data storage weapons:tmp current{key: "light_damage"} run function weapons:umbral_greaves/stat/light_damage/line
execute if data storage weapons:tmp current{key: "light_damage_raw"} run function weapons:umbral_greaves/stat/light_damage_raw/line
execute if data storage weapons:tmp current{key: "attack_speed"} run function weapons:umbral_greaves/stat/attack_speed/line
execute if data storage weapons:tmp current{key: "critical_rate"} run function weapons:umbral_greaves/stat/critical_rate/line
execute if data storage weapons:tmp current{key: "spell_cost"} run function weapons:umbral_greaves/stat/spell_cost/line
execute if data storage weapons:tmp current{key: "spell_duration"} run function weapons:umbral_greaves/stat/spell_duration/line
execute if data storage weapons:tmp current{key: "spell_range"} run function weapons:umbral_greaves/stat/spell_range/line
execute if data storage weapons:tmp current{key: "spell_efficiency"} run function weapons:umbral_greaves/stat/spell_efficiency/line
execute if data storage weapons:tmp current{key: "spell_homing"} run function weapons:umbral_greaves/stat/spell_homing/line
execute if data storage weapons:tmp current{key: "max_mana"} run function weapons:umbral_greaves/stat/max_mana/line
execute if data storage weapons:tmp current{key: "mana_steal"} run function weapons:umbral_greaves/stat/mana_steal/line
execute if data storage weapons:tmp current{key: "mana_regen"} run function weapons:umbral_greaves/stat/mana_regen/line
execute if data storage weapons:tmp current{key: "earth_defence"} run function weapons:umbral_greaves/stat/earth_defence/line
execute if data storage weapons:tmp current{key: "thunder_defence"} run function weapons:umbral_greaves/stat/thunder_defence/line
execute if data storage weapons:tmp current{key: "water_defence"} run function weapons:umbral_greaves/stat/water_defence/line
execute if data storage weapons:tmp current{key: "fire_defence"} run function weapons:umbral_greaves/stat/fire_defence/line
execute if data storage weapons:tmp current{key: "air_defence"} run function weapons:umbral_greaves/stat/air_defence/line
execute if data storage weapons:tmp current{key: "light_defence"} run function weapons:umbral_greaves/stat/light_defence/line
execute if data storage weapons:tmp current{key: "darkness_defence"} run function weapons:umbral_greaves/stat/darkness_defence/line
execute if data storage weapons:tmp current{key: "health"} run function weapons:umbral_greaves/stat/health/line
execute if data storage weapons:tmp current{key: "health_regen"} run function weapons:umbral_greaves/stat/health_regen/line
execute if data storage weapons:tmp current{key: "health_regen_raw"} run function weapons:umbral_greaves/stat/health_regen_raw/line
execute if data storage weapons:tmp current{key: "life_steal"} run function weapons:umbral_greaves/stat/life_steal/line
execute if data storage weapons:tmp current{key: "healing_efficiency"} run function weapons:umbral_greaves/stat/healing_efficiency/line
execute if data storage weapons:tmp current.key run data modify storage weapons:tmp text.stat_lines append from storage weapons:tmp line
data remove storage weapons:tmp current
data modify storage weapons:tmp current set from storage weapons:tmp instance.stats[4]
execute if data storage weapons:tmp current{key: "darkness_damage"} run function weapons:umbral_greaves/stat/darkness_damage/line
execute if data storage weapons:tmp current{key: "darkness_damage_raw"} run function weapons:umbral_greaves/stat/darkness_damage_raw/line
execute if data storage weapons:tmp current{key: "critical_damage_bonus"} run function weapons:umbral_greaves/stat/critical_damage_bonus/line
execute if data storage weapons:tmp current{key: "spell_cooldown"} run function weapons:umbral_greaves/stat/spell_cooldown/line
execute if data storage weapons:tmp current{key: "earth_damage"} run function weapons:umbral_greaves/stat/earth_damage/line
execute if data storage weapons:tmp current{key: "earth_damage_raw"} run function weapons:umbral_greaves/stat/earth_damage_raw/line
execute if data storage weapons:tmp current{key: "thunder_damage"} run function weapons:umbral_greaves/stat/thunder_damage/line
execute if data storage weapons:tmp current{key: "thunder_damage_raw"} run function weapons:umbral_greaves/stat/thunder_damage_raw/line
execute if data storage weapons:tmp current{key: "water_damage"} run function weapons:umbral_greaves/stat/water_damage/line
execute if data storage weapons:tmp current{key: "water_damage_raw"} run function weapons:umbral_greaves/stat/water_damage_raw/line
execute if data storage weapons:tmp current{key: "fire_damage"} run function weapons:umbral_greaves/stat/fire_damage/line
execute if data storage weapons:tmp current{key: "fire_damage_raw"} run function weapons:umbral_greaves/stat/fire_damage_raw/line
execute if data storage weapons:tmp current{key: "air_damage"} run function weapons:umbral_greaves/stat/air_damage/line
execute if data storage weapons:tmp current{key: "air_damage_raw"} run function weapons:umbral_greaves/stat/air_damage_raw/line
execute if data storage weapons:tmp current{key: "light_damage"} run function weapons:umbral_greaves/stat/light_damage/line
execute if data storage weapons:tmp current{key: "light_damage_raw"} run function weapons:umbral_greaves/stat/light_damage_raw/line
execute if data storage weapons:tmp current{key: "attack_speed"} run function weapons:umbral_greaves/stat/attack_speed/line
execute if data storage weapons:tmp current{key: "critical_rate"} run function weapons:umbral_greaves/stat/critical_rate/line
execute if data storage weapons:tmp current{key: "spell_cost"} run function weapons:umbral_greaves/stat/spell_cost/line
execute if data storage weapons:tmp current{key: "spell_duration"} run function weapons:umbral_greaves/stat/spell_duration/line
execute if data storage weapons:tmp current{key: "spell_range"} run function weapons:umbral_greaves/stat/spell_range/line
execute if data storage weapons:tmp current{key: "spell_efficiency"} run function weapons:umbral_greaves/stat/spell_efficiency/line
execute if data storage weapons:tmp current{key: "spell_homing"} run function weapons:umbral_greaves/stat/spell_homing/line
execute if data storage weapons:tmp current{key: "max_mana"} run function weapons:umbral_greaves/stat/max_mana/line
execute if data storage weapons:tmp current{key: "mana_steal"} run function weapons:umbral_greaves/stat/mana_steal/line
execute if data storage weapons:tmp current{key: "mana_regen"} run function weapons:umbral_greaves/stat/mana_regen/line
execute if data storage weapons:tmp current{key: "earth_defence"} run function weapons:umbral_greaves/stat/earth_defence/line
execute if data storage weapons:tmp current{key: "thunder_defence"} run function weapons:umbral_greaves/stat/thunder_defence/line
execute if data storage weapons:tmp current{key: "water_defence"} run function weapons:umbral_greaves/stat/water_defence/line
execute if data storage weapons:tmp current{key: "fire_defence"} run function weapons:umbral_greaves/stat/fire_defence/line
execute if data storage weapons:tmp current{key: "air_defence"} run function weapons:umbral_greaves/stat/air_defence/line
execute if data storage weapons:tmp current{key: "light_defence"} run function weapons:umbral_greaves/stat/light_defence/line
execute if data storage weapons:tmp current{key: "darkness_defence"} run function weapons:umbral_greaves/stat/darkness_defence/line
execute if data storage weapons:tmp current{key: "health"} run function weapons:umbral_greaves/stat/health/line
execute if data storage weapons:tmp current{key: "health_regen"} run function weapons:umbral_greaves/stat/health_regen/line
execute if data storage weapons:tmp current{key: "health_regen_raw"} run function weapons:umbral_greaves/stat/health_regen_raw/line
execute if data storage weapons:tmp current{key: "life_steal"} run function weapons:umbral_greaves/stat/life_steal/line
execute if data storage weapons:tmp current{key: "healing_efficiency"} run function weapons:umbral_greaves/stat/healing_efficiency/line
execute if data storage weapons:tmp current.key run data modify storage weapons:tmp text.stat_lines append from storage weapons:tmp line
data remove storage weapons:tmp current
data modify storage weapons:tmp current set from storage weapons:tmp instance.stats[5]
execute if data storage weapons:tmp current{key: "darkness_damage"} run function weapons:umbral_greaves/stat/darkness_damage/line
execute if data storage weapons:tmp current{key: "darkness_damage_raw"} run function weapons:umbral_greaves/stat/darkness_damage_raw/line
execute if data storage weapons:tmp current{key: "critical_damage_bonus"} run function weapons:umbral_greaves/stat/critical_damage_bonus/line
execute if data storage weapons:tmp current{key: "spell_cooldown"} run function weapons:umbral_greaves/stat/spell_cooldown/line
execute if data storage weapons:tmp current{key: "earth_damage"} run function weapons:umbral_greaves/stat/earth_damage/line
execute if data storage weapons:tmp current{key: "earth_damage_raw"} run function weapons:umbral_greaves/stat/earth_damage_raw/line
execute if data storage weapons:tmp current{key: "thunder_damage"} run function weapons:umbral_greaves/stat/thunder_damage/line
execute if data storage weapons:tmp current{key: "thunder_damage_raw"} run function weapons:umbral_greaves/stat/thunder_damage_raw/line
execute if data storage weapons:tmp current{key: "water_damage"} run function weapons:umbral_greaves/stat/water_damage/line
execute if data storage weapons:tmp current{key: "water_damage_raw"} run function weapons:umbral_greaves/stat/water_damage_raw/line
execute if data storage weapons:tmp current{key: "fire_damage"} run function weapons:umbral_greaves/stat/fire_damage/line
execute if data storage weapons:tmp current{key: "fire_damage_raw"} run function weapons:umbral_greaves/stat/fire_damage_raw/line
execute if data storage weapons:tmp current{key: "air_damage"} run function weapons:umbral_greaves/stat/air_damage/line
execute if data storage weapons:tmp current{key: "air_damage_raw"} run function weapons:umbral_greaves/stat/air_damage_raw/line
execute if data storage weapons:tmp current{key: "light_damage"} run function weapons:umbral_greaves/stat/light_damage/line
execute if data storage weapons:tmp current{key: "light_damage_raw"} run function weapons:umbral_greaves/stat/light_damage_raw/line
execute if data storage weapons:tmp current{key: "attack_speed"} run function weapons:umbral_greaves/stat/attack_speed/line
execute if data storage weapons:tmp current{key: "critical_rate"} run function weapons:umbral_greaves/stat/critical_rate/line
execute if data storage weapons:tmp current{key: "spell_cost"} run function weapons:umbral_greaves/stat/spell_cost/line
execute if data storage weapons:tmp current{key: "spell_duration"} run function weapons:umbral_greaves/stat/spell_duration/line
execute if data storage weapons:tmp current{key: "spell_range"} run function weapons:umbral_greaves/stat/spell_range/line
execute if data storage weapons:tmp current{key: "spell_efficiency"} run function weapons:umbral_greaves/stat/spell_efficiency/line
execute if data storage weapons:tmp current{key: "spell_homing"} run function weapons:umbral_greaves/stat/spell_homing/line
execute if data storage weapons:tmp current{key: "max_mana"} run function weapons:umbral_greaves/stat/max_mana/line
execute if data storage weapons:tmp current{key: "mana_steal"} run function weapons:umbral_greaves/stat/mana_steal/line
execute if data storage weapons:tmp current{key: "mana_regen"} run function weapons:umbral_greaves/stat/mana_regen/line
execute if data storage weapons:tmp current{key: "earth_defence"} run function weapons:umbral_greaves/stat/earth_defence/line
execute if data storage weapons:tmp current{key: "thunder_defence"} run function weapons:umbral_greaves/stat/thunder_defence/line
execute if data storage weapons:tmp current{key: "water_defence"} run function weapons:umbral_greaves/stat/water_defence/line
execute if data storage weapons:tmp current{key: "fire_defence"} run function weapons:umbral_greaves/stat/fire_defence/line
execute if data storage weapons:tmp current{key: "air_defence"} run function weapons:umbral_greaves/stat/air_defence/line
execute if data storage weapons:tmp current{key: "light_defence"} run function weapons:umbral_greaves/stat/light_defence/line
execute if data storage weapons:tmp current{key: "darkness_defence"} run function weapons:umbral_greaves/stat/darkness_defence/line
execute if data storage weapons:tmp current{key: "health"} run function weapons:umbral_greaves/stat/health/line
execute if data storage weapons:tmp current{key: "health_regen"} run function weapons:umbral_greaves/stat/health_regen/line
execute if data storage weapons:tmp current{key: "health_regen_raw"} run function weapons:umbral_greaves/stat/health_regen_raw/line
execute if data storage weapons:tmp current{key: "life_steal"} run function weapons:umbral_greaves/stat/life_steal/line
execute if data storage weapons:tmp current{key: "healing_efficiency"} run function weapons:umbral_greaves/stat/healing_efficiency/line
execute if data storage weapons:tmp current.key run data modify storage weapons:tmp text.stat_lines append from storage weapons:tmp line
data remove storage weapons:tmp current
data modify storage weapons:tmp current set from storage weapons:tmp instance.stats[6]
execute if data storage weapons:tmp current{key: "darkness_damage"} run function weapons:umbral_greaves/stat/darkness_damage/line
execute if data storage weapons:tmp current{key: "darkness_damage_raw"} run function weapons:umbral_greaves/stat/darkness_damage_raw/line
execute if data storage weapons:tmp current{key: "critical_damage_bonus"} run function weapons:umbral_greaves/stat/critical_damage_bonus/line
execute if data storage weapons:tmp current{key: "spell_cooldown"} run function weapons:umbral_greaves/stat/spell_cooldown/line
execute if data storage weapons:tmp current{key: "earth_damage"} run function weapons:umbral_greaves/stat/earth_damage/line
execute if data storage weapons:tmp current{key: "earth_damage_raw"} run function weapons:umbral_greaves/stat/earth_damage_raw/line
execute if data storage weapons:tmp current{key: "thunder_damage"} run function weapons:umbral_greaves/stat/thunder_damage/line
execute if data storage weapons:tmp current{key: "thunder_damage_raw"} run function weapons:umbral_greaves/stat/thunder_damage_raw/line
execute if data storage weapons:tmp current{key: "water_damage"} run function weapons:umbral_greaves/stat/water_damage/line
execute if data storage weapons:tmp current{key: "water_damage_raw"} run function weapons:umbral_greaves/stat/water_damage_raw/line
execute if data storage weapons:tmp current{key: "fire_damage"} run function weapons:umbral_greaves/stat/fire_damage/line
execute if data storage weapons:tmp current{key: "fire_damage_raw"} run function weapons:umbral_greaves/stat/fire_damage_raw/line
execute if data storage weapons:tmp current{key: "air_damage"} run function weapons:umbral_greaves/stat/air_damage/line
execute if data storage weapons:tmp current{key: "air_damage_raw"} run function weapons:umbral_greaves/stat/air_damage_raw/line
execute if data storage weapons:tmp current{key: "light_damage"} run function weapons:umbral_greaves/stat/light_damage/line
execute if data storage weapons:tmp current{key: "light_damage_raw"} run function weapons:umbral_greaves/stat/light_damage_raw/line
execute if data storage weapons:tmp current{key: "attack_speed"} run function weapons:umbral_greaves/stat/attack_speed/line
execute if data storage weapons:tmp current{key: "critical_rate"} run function weapons:umbral_greaves/stat/critical_rate/line
execute if data storage weapons:tmp current{key: "spell_cost"} run function weapons:umbral_greaves/stat/spell_cost/line
execute if data storage weapons:tmp current{key: "spell_duration"} run function weapons:umbral_greaves/stat/spell_duration/line
execute if data storage weapons:tmp current{key: "spell_range"} run function weapons:umbral_greaves/stat/spell_range/line
execute if data storage weapons:tmp current{key: "spell_efficiency"} run function weapons:umbral_greaves/stat/spell_efficiency/line
execute if data storage weapons:tmp current{key: "spell_homing"} run function weapons:umbral_greaves/stat/spell_homing/line
execute if data storage weapons:tmp current{key: "max_mana"} run function weapons:umbral_greaves/stat/max_mana/line
execute if data storage weapons:tmp current{key: "mana_steal"} run function weapons:umbral_greaves/stat/mana_steal/line
execute if data storage weapons:tmp current{key: "mana_regen"} run function weapons:umbral_greaves/stat/mana_regen/line
execute if data storage weapons:tmp current{key: "earth_defence"} run function weapons:umbral_greaves/stat/earth_defence/line
execute if data storage weapons:tmp current{key: "thunder_defence"} run function weapons:umbral_greaves/stat/thunder_defence/line
execute if data storage weapons:tmp current{key: "water_defence"} run function weapons:umbral_greaves/stat/water_defence/line
execute if data storage weapons:tmp current{key: "fire_defence"} run function weapons:umbral_greaves/stat/fire_defence/line
execute if data storage weapons:tmp current{key: "air_defence"} run function weapons:umbral_greaves/stat/air_defence/line
execute if data storage weapons:tmp current{key: "light_defence"} run function weapons:umbral_greaves/stat/light_defence/line
execute if data storage weapons:tmp current{key: "darkness_defence"} run function weapons:umbral_greaves/stat/darkness_defence/line
execute if data storage weapons:tmp current{key: "health"} run function weapons:umbral_greaves/stat/health/line
execute if data storage weapons:tmp current{key: "health_regen"} run function weapons:umbral_greaves/stat/health_regen/line
execute if data storage weapons:tmp current{key: "health_regen_raw"} run function weapons:umbral_greaves/stat/health_regen_raw/line
execute if data storage weapons:tmp current{key: "life_steal"} run function weapons:umbral_greaves/stat/life_steal/line
execute if data storage weapons:tmp current{key: "healing_efficiency"} run function weapons:umbral_greaves/stat/healing_efficiency/line
execute if data storage weapons:tmp current.key run data modify storage weapons:tmp text.stat_lines append from storage weapons:tmp line
data modify storage weapons:tmp stat_count set value 0
execute store result storage weapons:tmp stat_count int 1 run execute if data storage weapons:tmp instance.stats[].key
