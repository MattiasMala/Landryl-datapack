# /function weapons:damage/move {from: "fire", to: "water"}: the same damage range, another
# damage type (same rules as weapons:damage/set).
execute unless function weapons:instance/from_hand run return run tellraw @s {text: "Hold a weapon of this pack.", color: "red"}
execute unless data storage weapons:tmp model{kind: "weapon"} run return run tellraw @s {text: "Hold a weapon of this pack (armour has no base damage or attack speed).", color: "red"}
$execute unless data storage weapons:db damage_parts.$(to) run return run tellraw @s {text: "Unknown element \"$(to)\": earth, thunder, water, fire, air, light, darkness or elemental.", color: "red"}
$execute unless data storage weapons:tmp instance.damage.$(from) run return run tellraw @s {text: "This weapon has no $(from) damage.", color: "red"}
$execute if data storage weapons:tmp instance.damage.$(to) run return run tellraw @s {text: "This weapon already has $(to) damage: change that one, or remove it first.", color: "red"}
$data modify storage weapons:tmp instance.damage.$(to) set from storage weapons:tmp instance.damage.$(from)
$data remove storage weapons:tmp instance.damage.$(from)
execute unless function weapons:damage/apply run return 0
$tellraw @s {text: "Base damage: $(from) → $(to)", color: "green"}
