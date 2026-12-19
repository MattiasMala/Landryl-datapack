data modify storage weapons:tmp panel set value {element: "light", name: "Light"}
data modify storage weapons:tmp panel.min set from storage weapons:tmp instance.damage.light.min
data modify storage weapons:tmp panel.max set from storage weapons:tmp instance.damage.light.max
function weapons:admin/line/damage with storage weapons:tmp panel
