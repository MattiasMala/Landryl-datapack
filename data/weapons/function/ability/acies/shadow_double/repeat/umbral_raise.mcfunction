scoreboard players operation @s weapons.a.double_umbral = #t.life weapons.calc
scoreboard players set @s weapons.move 16
scoreboard players set @s weapons.move_t 0
scoreboard players set @s weapons.body_t 11
scoreboard players add @s weapons.body 1
execute unless score @s weapons.body matches 0..1 run scoreboard players set @s weapons.body 0
execute if score @s weapons.body matches 0 run item modify entity @s weapon.mainhand weapons:move/body/12_0
execute if score @s weapons.body matches 1 run item modify entity @s weapon.mainhand weapons:move/body/12_1
execute on passengers run kill @s[tag=weapons.d_umbral]
tag @s add weapons.vfx_mount
execute unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/40
tag @s remove weapons.vfx_mount
playsound minecraft:item.trident.riptide_1 player @a ~ ~ ~ 0.5 1.7
function weapons:impact/hit/7
