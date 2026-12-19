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
execute if data storage weapons:tmp text.elements.extra[0] run data modify storage weapons:tmp text.elements.extra[0].color set value "#FFCCCC"
data modify storage weapons:tmp skill_points set value 30
function weapons:dawn_treads/skill/intelligence
data modify storage weapons:tmp text.skill_0 set from storage weapons:tmp line
data modify storage weapons:tmp skill_points set value 25
function weapons:dawn_treads/skill/strength
data modify storage weapons:tmp text.skill_1 set from storage weapons:tmp line
data modify storage weapons:tmp skill_points set value 15
function weapons:dawn_treads/skill/agility
data modify storage weapons:tmp text.skill_2 set from storage weapons:tmp line
data remove storage weapons:tmp current
data modify storage weapons:tmp current set from storage weapons:tmp instance.enchantments[0]
data modify storage weapons:tmp text.frame_0 set value {text: "", extra: [{text: "\ue007", font: "minecraft:tooltip/requirement/frame", color: "white"}, {text: "\U000cffe7", font: "minecraft:space"}]}
execute if data storage weapons:tmp current.id run data modify storage weapons:tmp text.frame_0 set value {text: "", extra: [{text: "\ue004", font: "minecraft:tooltip/requirement/frame", color: "white"}, {text: "\U000cffe7", font: "minecraft:space"}]}
function weapons:enchantment/texts
data modify storage weapons:tmp text.enchantment_0 set from storage weapons:tmp enchantment_group
data modify storage weapons:tmp text.level_0 set from storage weapons:tmp level_group
data remove storage weapons:tmp current
data modify storage weapons:tmp current set from storage weapons:tmp instance.enchantments[1]
data modify storage weapons:tmp text.frame_1 set value {text: "", extra: [{text: "\ue007", font: "minecraft:tooltip/requirement/frame", color: "white"}, {text: "\U000cffe7", font: "minecraft:space"}]}
execute if data storage weapons:tmp current.id run data modify storage weapons:tmp text.frame_1 set value {text: "", extra: [{text: "\ue004", font: "minecraft:tooltip/requirement/frame", color: "white"}, {text: "\U000cffe7", font: "minecraft:space"}]}
function weapons:enchantment/texts
data modify storage weapons:tmp text.enchantment_1 set from storage weapons:tmp enchantment_group
data modify storage weapons:tmp text.level_1 set from storage weapons:tmp level_group
data remove storage weapons:tmp current
data modify storage weapons:tmp current set from storage weapons:tmp instance.enchantments[2]
data modify storage weapons:tmp text.frame_2 set value {text: "", extra: [{text: "\ue007", font: "minecraft:tooltip/requirement/frame", color: "white"}, {text: "\U000cffe7", font: "minecraft:space"}]}
execute if data storage weapons:tmp current.id run data modify storage weapons:tmp text.frame_2 set value {text: "", extra: [{text: "\ue004", font: "minecraft:tooltip/requirement/frame", color: "white"}, {text: "\U000cffe7", font: "minecraft:space"}]}
function weapons:enchantment/texts
data modify storage weapons:tmp text.enchantment_2 set from storage weapons:tmp enchantment_group
data modify storage weapons:tmp text.level_2 set from storage weapons:tmp level_group
data remove storage weapons:tmp current
data modify storage weapons:tmp current set from storage weapons:tmp instance.enchantments[3]
data modify storage weapons:tmp text.frame_3 set value {text: "", extra: [{text: "\ue007", font: "minecraft:tooltip/requirement/frame", color: "white"}, {text: "\U000cffe7", font: "minecraft:space"}]}
execute if data storage weapons:tmp current.id run data modify storage weapons:tmp text.frame_3 set value {text: "", extra: [{text: "\ue004", font: "minecraft:tooltip/requirement/frame", color: "white"}, {text: "\U000cffe7", font: "minecraft:space"}]}
function weapons:enchantment/texts
data modify storage weapons:tmp text.enchantment_3 set from storage weapons:tmp enchantment_group
data modify storage weapons:tmp text.level_3 set from storage weapons:tmp level_group
data remove storage weapons:tmp current
data modify storage weapons:tmp current set from storage weapons:tmp instance.enchantments[4]
data modify storage weapons:tmp text.frame_4 set value {text: "", extra: [{text: "\ue007", font: "minecraft:tooltip/requirement/frame", color: "white"}, {text: "\U000cffe7", font: "minecraft:space"}]}
execute if data storage weapons:tmp current.id run data modify storage weapons:tmp text.frame_4 set value {text: "", extra: [{text: "\ue004", font: "minecraft:tooltip/requirement/frame", color: "white"}, {text: "\U000cffe7", font: "minecraft:space"}]}
function weapons:enchantment/texts
data modify storage weapons:tmp text.enchantment_4 set from storage weapons:tmp enchantment_group
data modify storage weapons:tmp text.level_4 set from storage weapons:tmp level_group
data modify storage weapons:tmp text.stat_lines set value []
data remove storage weapons:tmp current
data modify storage weapons:tmp current set from storage weapons:tmp instance.stats[0]
execute if data storage weapons:tmp current{key: "light_damage"} run function weapons:dawn_treads/stat/light_damage/line
execute if data storage weapons:tmp current{key: "light_defence"} run function weapons:dawn_treads/stat/light_defence/line
execute if data storage weapons:tmp current{key: "healing_efficiency"} run function weapons:dawn_treads/stat/healing_efficiency/line
execute if data storage weapons:tmp current.key run data modify storage weapons:tmp text.stat_lines append from storage weapons:tmp line
data remove storage weapons:tmp current
data modify storage weapons:tmp current set from storage weapons:tmp instance.stats[1]
execute if data storage weapons:tmp current{key: "light_damage"} run function weapons:dawn_treads/stat/light_damage/line
execute if data storage weapons:tmp current{key: "light_defence"} run function weapons:dawn_treads/stat/light_defence/line
execute if data storage weapons:tmp current{key: "healing_efficiency"} run function weapons:dawn_treads/stat/healing_efficiency/line
execute if data storage weapons:tmp current.key run data modify storage weapons:tmp text.stat_lines append from storage weapons:tmp line
data remove storage weapons:tmp current
data modify storage weapons:tmp current set from storage weapons:tmp instance.stats[2]
execute if data storage weapons:tmp current{key: "light_damage"} run function weapons:dawn_treads/stat/light_damage/line
execute if data storage weapons:tmp current{key: "light_defence"} run function weapons:dawn_treads/stat/light_defence/line
execute if data storage weapons:tmp current{key: "healing_efficiency"} run function weapons:dawn_treads/stat/healing_efficiency/line
execute if data storage weapons:tmp current.key run data modify storage weapons:tmp text.stat_lines append from storage weapons:tmp line
data modify storage weapons:tmp stat_count set value 0
execute store result storage weapons:tmp stat_count int 1 run execute if data storage weapons:tmp instance.stats[].key
