# Run as a player after changing storage weapons:tmp instance: saves it into the held item
# (armour: its real enchantments too) under a new number (a duplicate of the copy, made in
# creative mode, must not pass for the changed one), redraws its tooltip, makes the player
# state recompute and, while the admin panel is open (tag weapons.admin), prints it again.

function weapons:instance/prepare with storage weapons:tmp instance
data modify storage weapons:tmp args set value {}
data modify storage weapons:tmp args.id set from storage weapons:tmp instance.id
data modify storage weapons:tmp args.stats set from storage weapons:tmp stat_count
function weapons:instance/new_uid
item modify entity @s weapon.mainhand weapons:instance/save
execute if data storage weapons:tmp model{kind: "armour"} run function weapons:instance/real_enchantments
function weapons:instance/redraw_hand with storage weapons:tmp args
scoreboard players set @s weapons.held_uid -1
execute if entity @s[tag=weapons.admin] run function weapons:admin
