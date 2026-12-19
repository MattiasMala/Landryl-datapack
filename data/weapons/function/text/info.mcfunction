execute store result storage weapons:tmp info_args.tier int 1 run data get storage weapons:tmp instance.speed_tier
function weapons:text/speed with storage weapons:tmp info_args
data modify storage weapons:tmp text.damage set value {text: "", extra: []}
execute if data storage weapons:tmp instance.damage.earth run function weapons:text/info/nested_execute_0
execute if data storage weapons:tmp instance.damage.thunder run function weapons:text/info/nested_execute_1
execute if data storage weapons:tmp instance.damage.water run function weapons:text/info/nested_execute_2
execute if data storage weapons:tmp instance.damage.fire run function weapons:text/info/nested_execute_3
execute if data storage weapons:tmp instance.damage.air run function weapons:text/info/nested_execute_4
execute if data storage weapons:tmp instance.damage.light run function weapons:text/info/nested_execute_5
execute if data storage weapons:tmp instance.damage.darkness run function weapons:text/info/nested_execute_6
execute if data storage weapons:tmp instance.damage.elemental run function weapons:text/info/nested_execute_7
scoreboard players set #mask weapons.calc 0
execute if data storage weapons:tmp instance.damage.earth run scoreboard players add #mask weapons.calc 1
execute if data storage weapons:tmp instance.damage.thunder run scoreboard players add #mask weapons.calc 2
execute if data storage weapons:tmp instance.damage.water run scoreboard players add #mask weapons.calc 4
execute if data storage weapons:tmp instance.damage.fire run scoreboard players add #mask weapons.calc 8
execute if data storage weapons:tmp instance.damage.air run scoreboard players add #mask weapons.calc 16
execute if data storage weapons:tmp instance.damage.light run scoreboard players add #mask weapons.calc 32
execute if data storage weapons:tmp instance.damage.darkness run scoreboard players add #mask weapons.calc 64
execute if data storage weapons:tmp instance.damage.elemental run scoreboard players add #mask weapons.calc 128
execute store result storage weapons:tmp info_args.mask int 1 run scoreboard players get #mask weapons.calc
function weapons:text/pill with storage weapons:tmp info_args
function weapons:combat/inputs/item
scoreboard players set #mode weapons.calc 1
function weapons:combat/damage
scoreboard players operation #tier weapons.calc = #in.rawAttackSpeed weapons.calc
execute store result score #t weapons.calc run data get storage weapons:tmp instance.speed_tier
scoreboard players operation #tier weapons.calc += #t weapons.calc
execute if score #tier weapons.calc matches ..-1 run scoreboard players set #tier weapons.calc 0
execute if score #tier weapons.calc matches 6.. run scoreboard players set #tier weapons.calc 6
execute store result storage weapons:tmp info_args.tier int 1 run scoreboard players get #tier weapons.calc
function weapons:text/ticks with storage weapons:tmp info_args
scoreboard players operation #total weapons.calc *= #ten weapons.calc
scoreboard players operation #total weapons.calc /= #ticks weapons.calc
execute store result storage weapons:tmp info.dps int 1 run scoreboard players get #total weapons.calc
data modify storage weapons:tmp args set value {sign: "", unit: ""}
data modify storage weapons:tmp args.value set from storage weapons:tmp info.dps
function weapons:text/number with storage weapons:tmp args
data modify storage weapons:tmp text.dps.extra[0].text set from storage weapons:tmp string
