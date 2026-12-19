# /function weapons:dummy/give: an armor stand that, once placed, is a training dummy.
# Hit it, then look at it: the action bar shows DPS, total damage and the last hit.
# It has no arms and takes no items (DisabledSlots: every slot): a right click must not hand it
# the weapon. weapons:combat/dummy/tick does the same to the dummies placed before, and gives
# every dummy the box that turns a right click on it into an attack.
give @s minecraft:armor_stand[minecraft:item_name={text: "Training Dummy", color: "gold"}, minecraft:lore=[{text: "Place it, hit it, look at it:", color: "gray", italic: false}, {text: "DPS, total damage and last hit", color: "gray", italic: false}], minecraft:entity_data={id: "minecraft:armor_stand", Tags: ["weapons.dummy", "weapons.dummy.bare"], CustomName: {text: "Training Dummy", color: "gold"}, CustomNameVisible: 1b, ShowArms: 0b, DisabledSlots: 4144959, Invulnerable: 1b}]
