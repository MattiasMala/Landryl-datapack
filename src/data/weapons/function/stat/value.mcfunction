# /function weapons:stat/value {slot: 1, value: 40}
# Sets by hand the value of the substat in a slot of the held weapon,
# within the weapon's range for that substat (the min and max of its definition).
execute unless function weapons:instance/from_hand run return run tellraw @s {text: "Hold a weapon or armour piece of this pack.", color: "red"}
execute if data storage weapons:tmp model{fixed: 1b} run return run tellraw @s {text: "Apex substats are fixed.", color: "red"}
$data modify storage weapons:tmp args set value {slot: $(slot), value: $(value)}
execute store result score #count weapons.calc run data get storage weapons:tmp instance.stats
execute unless function weapons:slot/index run return 0
scoreboard players set #found weapons.calc 0
function weapons:stat/value_key with storage weapons:tmp args
execute if score #found weapons.calc matches 0 run return run tellraw @s {text: "That substat slot is empty: put a substat there first.", color: "red"}
function weapons:stat/value_range with storage weapons:tmp args
execute unless score #value weapons.calc >= #low weapons.calc run return run tellraw @s [{text: "Out of range: this substat goes from ", color: "red"}, {score: {name: "#low", objective: "weapons.calc"}}, " to ", {score: {name: "#high", objective: "weapons.calc"}}, "."]
execute unless score #value weapons.calc <= #high weapons.calc run return run tellraw @s [{text: "Out of range: this substat goes from ", color: "red"}, {score: {name: "#low", objective: "weapons.calc"}}, " to ", {score: {name: "#high", objective: "weapons.calc"}}, "."]
function weapons:stat/value_write with storage weapons:tmp args
function weapons:instance/to_hand
$tellraw @s {text: "Slot $(slot): value $(value)", color: "green"}
