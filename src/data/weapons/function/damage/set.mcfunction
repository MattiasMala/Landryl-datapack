# /function weapons:damage/set {element: "fire", min: 300, max: 375}
# Base damage of one damage type of the held weapon: earth, thunder, water, fire, air, light,
# darkness or elemental; adds it when the weapon does not have it. Light, Darkness and
# Elemental are alone on a weapon; the five base elements together become Elemental
# (weapons:damage/apply). The DPS in the tooltip follows.
execute unless function weapons:instance/from_hand run return run tellraw @s {text: "Hold a weapon of this pack.", color: "red"}
execute unless data storage weapons:tmp model{kind: "weapon"} run return run tellraw @s {text: "Hold a weapon of this pack (armour has no base damage or attack speed).", color: "red"}
$execute unless data storage weapons:db damage_parts.$(element) run return run tellraw @s {text: "Unknown element \"$(element)\": earth, thunder, water, fire, air, light, darkness or elemental.", color: "red"}
$scoreboard players set #min weapons.calc $(min)
$scoreboard players set #max weapons.calc $(max)
execute if score #min weapons.calc matches ..-1 run return run tellraw @s {text: "The minimum can't be negative.", color: "red"}
execute if score #max weapons.calc matches ..0 run return run tellraw @s {text: "The maximum must be at least 1 (to remove the element use weapons:damage/clear).", color: "red"}
execute if score #min weapons.calc > #max weapons.calc run return run tellraw @s {text: "The minimum is higher than the maximum.", color: "red"}
$data modify storage weapons:tmp instance.damage.$(element) set value {min: $(min), max: $(max)}
execute unless function weapons:damage/apply run return 0
$tellraw @s {text: "Base damage $(element): $(min)-$(max)", color: "green"}
