# Checks storage weapons:tmp args.slot (1-based) against score #count (number of slots) and
# writes args.index (0-based). Fails with a message when the slot does not exist.
execute store result score #slot weapons.calc run data get storage weapons:tmp args.slot
scoreboard players set #valid weapons.calc 1
execute unless score #slot weapons.calc matches 1.. run scoreboard players set #valid weapons.calc 0
execute if score #slot weapons.calc > #count weapons.calc run scoreboard players set #valid weapons.calc 0
execute if score #valid weapons.calc matches 0 run tellraw @s [{text: "Invalid slot: this weapon has slots 1 to ", color: "red"}, {score: {name: "#count", objective: "weapons.calc"}}]
execute if score #valid weapons.calc matches 0 run return fail
scoreboard players remove #slot weapons.calc 1
execute store result storage weapons:tmp args.index int 1 run scoreboard players get #slot weapons.calc
return 1
