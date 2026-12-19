execute unless function weapons:instance/from_hand run return run tellraw @s {text: "Hold a weapon or armour piece of this pack.", color: "red"}
execute if data storage weapons:tmp model{fixed: 1b} run return run tellraw @s {text: "Apex items keep their tier.", color: "red"}
$execute unless data storage weapons:tmp model.tiers.$(tier) run return run tellraw @s {text: "Tier: cinis, viridis, aether, arcanum or solis.", color: "red"}
$execute if data storage weapons:tmp model{tier: "$(tier)"} run return run tellraw @s {text: "Already $(tier).", color: "red"}
$data modify storage weapons:tmp instance.id set from storage weapons:tmp model.tiers.$(tier)
function weapons:instance/load_model with storage weapons:tmp instance
execute store result score #count weapons.calc run data get storage weapons:tmp instance.stats
execute store result score #slots weapons.calc run data get storage weapons:tmp model.stat_slots
function weapons:tier/grow
function weapons:tier/shrink
execute if data storage weapons:tmp model{kind: "weapon"} run function weapons:tier/damage
execute if data storage weapons:tmp model{kind: "armour"} run function weapons:tier/tertiary with storage weapons:tmp model.skills
function weapons:instance/style with storage weapons:tmp instance
function weapons:instance/to_hand
$tellraw @s {text: "Tier: $(tier).", color: "green"}
