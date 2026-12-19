scoreboard players remove @s weapons.body_t 1
execute if score @s weapons.body_t matches ..0 run return run function weapons:move/image/over
function weapons:move/image/mine
execute unless entity @e[type=minecraft:item_display, tag=weapons.image.mine, limit=1] run function weapons:move/image/new
data modify storage weapons:tmp lead set value {x: 0.0d, y: 0.0d, z: 0.0d, yaw: 0.0f, pitch: 0.0f}
function weapons:move/image/dispatch
tag @e[type=minecraft:item_display, tag=weapons.image.mine, limit=1] add weapons.mine
function weapons:move/display/place with storage weapons:tmp lead
tag @e[tag=weapons.mine] remove weapons.mine
tag @e[tag=weapons.image.mine] remove weapons.image.mine
scoreboard players add @s weapons.move_t 1
