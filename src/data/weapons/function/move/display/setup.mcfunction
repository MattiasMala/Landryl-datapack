# As a new display (its player tagged weapons.holder, #me their id): its tags and its item, a
# copy of the weapon the player holds without its tooltip and its data (weapons:move/bare: the
# item is sent to every player around). The item definition of the weapon draws the hold model
# on a display that shows items as "head" (landryl/assets.py, landryl/hold.py). The display moves to
# each new place in one tick, so it glides.
tag @s add weapons.display
tag @s add weapons.mine
scoreboard players operation @s weapons.pid = #me weapons.calc
data merge entity @s {item_display: "head", teleport_duration: 1}
item replace entity @s contents from entity @a[tag=weapons.holder, limit=1] weapon.mainhand
item modify entity @s contents weapons:move/bare
