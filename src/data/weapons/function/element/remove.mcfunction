# /function weapons:element/remove {element: "water"}: the held armour piece loses that element
# (it keeps at least one).
execute unless function weapons:instance/from_hand run return run tellraw @s {text: "Hold an armour piece of this pack.", color: "red"}
execute unless data storage weapons:tmp model{kind: "armour"} run return run tellraw @s {text: "Hold an armour piece of this pack.", color: "red"}
$execute unless data storage weapons:tmp instance.element.$(element) run return run tellraw @s {text: "It has no $(element).", color: "red"}
$data remove storage weapons:tmp instance.element.$(element)
execute store result score #count weapons.calc run data get storage weapons:tmp instance.element
execute if score #count weapons.calc matches 0 run return run tellraw @s {text: "An armour piece keeps at least one element.", color: "red"}
function weapons:instance/to_hand
$tellraw @s {text: "Element removed: $(element).", color: "green"}
