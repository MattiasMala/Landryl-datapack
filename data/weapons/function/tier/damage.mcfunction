scoreboard players set #count weapons.calc 0
execute if data storage weapons:tmp instance.damage.earth run scoreboard players add #count weapons.calc 1
execute if data storage weapons:tmp instance.damage.thunder run scoreboard players add #count weapons.calc 1
execute if data storage weapons:tmp instance.damage.water run scoreboard players add #count weapons.calc 1
execute if data storage weapons:tmp instance.damage.fire run scoreboard players add #count weapons.calc 1
execute if data storage weapons:tmp instance.damage.air run scoreboard players add #count weapons.calc 1
execute if data storage weapons:tmp instance.damage.light run scoreboard players add #count weapons.calc 1
execute if data storage weapons:tmp instance.damage.darkness run scoreboard players add #count weapons.calc 1
execute if data storage weapons:tmp instance.damage.elemental run scoreboard players add #count weapons.calc 1
execute if score #count weapons.calc matches 0 run return 0
execute store result storage weapons:tmp curve_args.speed int 1 run data get storage weapons:tmp instance.speed_tier
function weapons:tier/curve with storage weapons:tmp curve_args
scoreboard players operation #half weapons.calc = #count weapons.calc
scoreboard players operation #half weapons.calc += #count weapons.calc
scoreboard players operation #min weapons.calc += #min weapons.calc
scoreboard players operation #min weapons.calc += #count weapons.calc
scoreboard players operation #min weapons.calc /= #half weapons.calc
scoreboard players operation #max weapons.calc += #max weapons.calc
scoreboard players operation #max weapons.calc += #count weapons.calc
scoreboard players operation #max weapons.calc /= #half weapons.calc
execute if data storage weapons:tmp instance.damage.earth store result storage weapons:tmp instance.damage.earth.min int 1 run scoreboard players get #min weapons.calc
execute if data storage weapons:tmp instance.damage.earth store result storage weapons:tmp instance.damage.earth.max int 1 run scoreboard players get #max weapons.calc
execute if data storage weapons:tmp instance.damage.thunder store result storage weapons:tmp instance.damage.thunder.min int 1 run scoreboard players get #min weapons.calc
execute if data storage weapons:tmp instance.damage.thunder store result storage weapons:tmp instance.damage.thunder.max int 1 run scoreboard players get #max weapons.calc
execute if data storage weapons:tmp instance.damage.water store result storage weapons:tmp instance.damage.water.min int 1 run scoreboard players get #min weapons.calc
execute if data storage weapons:tmp instance.damage.water store result storage weapons:tmp instance.damage.water.max int 1 run scoreboard players get #max weapons.calc
execute if data storage weapons:tmp instance.damage.fire store result storage weapons:tmp instance.damage.fire.min int 1 run scoreboard players get #min weapons.calc
execute if data storage weapons:tmp instance.damage.fire store result storage weapons:tmp instance.damage.fire.max int 1 run scoreboard players get #max weapons.calc
execute if data storage weapons:tmp instance.damage.air store result storage weapons:tmp instance.damage.air.min int 1 run scoreboard players get #min weapons.calc
execute if data storage weapons:tmp instance.damage.air store result storage weapons:tmp instance.damage.air.max int 1 run scoreboard players get #max weapons.calc
execute if data storage weapons:tmp instance.damage.light store result storage weapons:tmp instance.damage.light.min int 1 run scoreboard players get #min weapons.calc
execute if data storage weapons:tmp instance.damage.light store result storage weapons:tmp instance.damage.light.max int 1 run scoreboard players get #max weapons.calc
execute if data storage weapons:tmp instance.damage.darkness store result storage weapons:tmp instance.damage.darkness.min int 1 run scoreboard players get #min weapons.calc
execute if data storage weapons:tmp instance.damage.darkness store result storage weapons:tmp instance.damage.darkness.max int 1 run scoreboard players get #max weapons.calc
execute if data storage weapons:tmp instance.damage.elemental store result storage weapons:tmp instance.damage.elemental.min int 1 run scoreboard players get #min weapons.calc
execute if data storage weapons:tmp instance.damage.elemental store result storage weapons:tmp instance.damage.elemental.max int 1 run scoreboard players get #max weapons.calc
tellraw @s [{text: "Base damage of this tier: ", color: "gray"}, {score: {name: "#min", objective: "weapons.calc"}, color: "white"}, {text: "-", color: "gray"}, {score: {name: "#max", objective: "weapons.calc"}, color: "white"}, {text: " per damage type.", color: "gray"}]
