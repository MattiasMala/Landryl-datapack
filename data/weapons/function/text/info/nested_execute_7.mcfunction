execute if data storage weapons:tmp text.damage.extra[0] run data modify storage weapons:tmp text.damage.extra append from storage weapons:db damage_gap
data modify storage weapons:tmp text.damage.extra append from storage weapons:db damage_parts.elemental
function weapons:text/range with storage weapons:tmp instance.damage.elemental
data modify storage weapons:tmp text.damage.extra append value {text: "", color: "#AEAEAE", font: "minecraft:language/landryl"}
data modify storage weapons:tmp text.damage.extra[-1].text set from storage weapons:tmp string
