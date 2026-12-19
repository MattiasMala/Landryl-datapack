# /function weapons:element/add {element: "water"}: the held armour piece also has that element:
# earth, thunder, water, fire, air, light, darkness or elemental. Light, Darkness and Elemental
# are alone; the five base elements together become Elemental (weapons:element/apply).
execute unless function weapons:instance/from_hand run return run tellraw @s {text: "Hold an armour piece of this pack (a weapon's elements are its base damage).", color: "red"}
execute unless data storage weapons:tmp model{kind: "armour"} run return run tellraw @s {text: "Hold an armour piece of this pack (a weapon's elements are its base damage).", color: "red"}
$execute unless data storage weapons:db damage_parts.$(element) run return run tellraw @s {text: "Unknown element \"$(element)\": earth, thunder, water, fire, air, light, darkness or elemental.", color: "red"}
$execute if data storage weapons:tmp instance.element.$(element) run return run tellraw @s {text: "It already has $(element).", color: "red"}
$data modify storage weapons:tmp instance.element.$(element) set value 1b
execute unless function weapons:element/apply run return 0
$tellraw @s {text: "Element added: $(element).", color: "green"}
