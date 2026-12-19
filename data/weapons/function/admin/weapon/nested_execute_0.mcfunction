data modify storage weapons:tmp panel set value {element: "earth", name: "Earth"}
data modify storage weapons:tmp panel.min set from storage weapons:tmp instance.damage.earth.min
data modify storage weapons:tmp panel.max set from storage weapons:tmp instance.damage.earth.max
function weapons:admin/line/damage with storage weapons:tmp panel
