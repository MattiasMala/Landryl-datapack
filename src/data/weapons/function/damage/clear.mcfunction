# /function weapons:damage/clear {element: "fire"}: the held weapon no longer deals that element.
execute unless function weapons:instance/from_hand run return run tellraw @s {text: "Hold a weapon of this pack.", color: "red"}
execute unless data storage weapons:tmp model{kind: "weapon"} run return run tellraw @s {text: "Hold a weapon of this pack (armour has no base damage or attack speed).", color: "red"}
$execute unless data storage weapons:tmp instance.damage.$(element) run return run tellraw @s {text: "This weapon has no $(element) damage.", color: "red"}
$data remove storage weapons:tmp instance.damage.$(element)
function weapons:instance/to_hand
$tellraw @s {text: "Base damage $(element) removed.", color: "green"}
