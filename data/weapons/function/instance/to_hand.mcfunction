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
