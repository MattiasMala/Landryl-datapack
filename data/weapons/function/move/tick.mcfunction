function weapons:move/display/find
scoreboard players set #began weapons.calc 0
scoreboard players set #detached weapons.calc 0
data modify storage weapons:tmp lead set value {x: 0.0d, y: 0.0d, z: 0.0d, yaw: 0.0f, pitch: 0.0f}
function weapons:move/dispatch
execute if score #began weapons.calc matches 1 run function weapons:move/again
execute if score #began weapons.calc matches 1 run function weapons:move/again
execute if score #detached weapons.calc matches 0 at @s run function weapons:move/display/follow
scoreboard players add @s weapons.move_t 1
tag @e[type=minecraft:item_display, tag=weapons.mine] remove weapons.mine
