data modify storage weapons:tmp panel set value {element: "darkness", name: "Darkness"}
data modify storage weapons:tmp panel.min set from storage weapons:tmp instance.damage.darkness.min
data modify storage weapons:tmp panel.max set from storage weapons:tmp instance.damage.darkness.max
function weapons:admin/line/damage with storage weapons:tmp panel
