data modify storage weapons:tmp panel set value {element: "air", name: "Air"}
data modify storage weapons:tmp panel.min set from storage weapons:tmp instance.damage.air.min
data modify storage weapons:tmp panel.max set from storage weapons:tmp instance.damage.air.max
function weapons:admin/line/damage with storage weapons:tmp panel
