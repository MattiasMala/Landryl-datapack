data modify storage weapons:tmp panel set value {element: "thunder", name: "Thunder"}
data modify storage weapons:tmp panel.min set from storage weapons:tmp instance.damage.thunder.min
data modify storage weapons:tmp panel.max set from storage weapons:tmp instance.damage.thunder.max
function weapons:admin/line/damage with storage weapons:tmp panel
