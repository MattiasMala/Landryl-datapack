tag @s add weapons.lure
data merge entity @s {Silent: 1b, NoGravity: 1b, immovable: 1b, hide_description: 1b}
effect give @s minecraft:invisibility infinite 0 true
attribute @s minecraft:scale base set 0.1
attribute @s minecraft:knockback_resistance base set 1
attribute @s minecraft:max_health base set 1024
data modify entity @s Health set value 1024.0f
tag @s add weapons.luring
execute as @e[distance=..6, type=!#weapons:not_target, type=!player, type=!minecraft:armor_stand, tag=!weapons.thing, tag=!weapons.companion] run damage @s 0 weapons:taunt by @e[type=minecraft:mannequin, tag=weapons.luring, limit=1]
tag @s add weapons.prey
execute as @e[type=minecraft:wolf, tag=weapons.wolf] if score @s weapons.t.owner = #t.owner weapons.calc run function weapons:ability/telum/call_wolf/send
tag @s remove weapons.prey
execute as @e[tag=weapons.hawk, scores={weapons.t.a=1}] if score @s weapons.t.owner = #t.owner weapons.calc run scoreboard players set @s weapons.t.b 1
tag @s remove weapons.luring
