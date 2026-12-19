data modify storage weapons:tmp panel set value {element: "water", name: "Water"}
data modify storage weapons:tmp panel.min set from storage weapons:tmp instance.damage.water.min
data modify storage weapons:tmp panel.max set from storage weapons:tmp instance.damage.water.max
function weapons:admin/line/damage with storage weapons:tmp panel
