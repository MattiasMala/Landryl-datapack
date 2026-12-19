# As a training dummy that can still take items, at its position: no arms, and no slot gives
# or takes an item (DisabledSlots 4144959: every slot, every way). A right click with a weapon
# used to put the weapon in its hand: whatever it holds or wears is dropped at its feet first.
SLOTS = ["weapon.mainhand", "weapon.offhand", "armor.head", "armor.chest", "armor.legs", "armor.feet"]

tag @s add weapons.stripping
for slot_name in SLOTS:
    execute if items entity @s slot_name * summon minecraft:item run item replace entity @s contents from entity @e[type=minecraft:armor_stand, tag=weapons.stripping, limit=1] slot_name
    item replace entity @s slot_name with minecraft:air
tag @s remove weapons.stripping
data merge entity @s {ShowArms: 0b, DisabledSlots: 4144959}
tag @s add weapons.dummy.bare
