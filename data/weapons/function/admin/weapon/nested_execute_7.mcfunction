data modify storage weapons:tmp panel set value {element: "elemental", name: "Elemental"}
data modify storage weapons:tmp panel.min set from storage weapons:tmp instance.damage.elemental.min
data modify storage weapons:tmp panel.max set from storage weapons:tmp instance.damage.elemental.max
function weapons:admin/line/damage with storage weapons:tmp panel
