execute unless function weapons:instance/from_hand run return run tellraw @s {text: "Hold a weapon or armour piece of this pack.", color: "red"}
data modify storage weapons:tmp panel set value {slot: 12}
data modify storage weapons:tmp panel.id set from storage weapons:tmp instance.id
function weapons:admin/pick/stat_of with storage weapons:tmp panel
