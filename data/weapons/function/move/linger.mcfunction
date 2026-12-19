function weapons:move/display/mine
data modify storage weapons:tmp lead set value {x: 0.0d, y: 0.0d, z: 0.0d, yaw: 0.0f, pitch: 0.0f}
function weapons:move/display/follow
scoreboard players remove @s weapons.linger 1
execute if score @s weapons.linger matches ..0 run function weapons:move/clear
tag @e[type=minecraft:item_display, tag=weapons.mine] remove weapons.mine
