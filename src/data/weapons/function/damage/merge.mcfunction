# weapons:tmp instance has all five base elements: they become one Elemental damage, min with
# min and max with max added up.
from landryl.identifications import BASE_ELEMENTS

scoreboard players set #min weapons.calc 0
scoreboard players set #max weapons.calc 0
for base_element in BASE_ELEMENTS:
    execute store result score #t weapons.calc run data get storage weapons:tmp f"instance.damage.{base_element}.min"
    scoreboard players operation #min weapons.calc += #t weapons.calc
    execute store result score #t weapons.calc run data get storage weapons:tmp f"instance.damage.{base_element}.max"
    scoreboard players operation #max weapons.calc += #t weapons.calc
    data remove storage weapons:tmp f"instance.damage.{base_element}"
data modify storage weapons:tmp instance.damage.elemental set value {min: 0, max: 0}
execute store result storage weapons:tmp instance.damage.elemental.min int 1 run scoreboard players get #min weapons.calc
execute store result storage weapons:tmp instance.damage.elemental.max int 1 run scoreboard players get #max weapons.calc
tellraw @s [{text: "Earth, Thunder, Water, Fire and Air together: Elemental damage ", color: "light_purple"}, {score: {name: "#min", objective: "weapons.calc"}}, "-", {score: {name: "#max", objective: "weapons.calc"}}]
