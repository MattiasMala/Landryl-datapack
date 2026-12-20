execute if score @s weapons.hit.fall matches 1.. run return 0
scoreboard players set #front weapons.calc 0
execute rotated ~ 0 positioned ^ ^ ^1000 on attacker if entity @s[distance=..1000] run scoreboard players set #front weapons.calc 1
execute if score #front weapons.calc matches 0 run return 0
scoreboard players set #t weapons.calc 400
scoreboard players operation #damage weapons.calc *= #t weapons.calc
scoreboard players operation #damage weapons.calc /= #thousand weapons.calc
execute unless score @s weapons.guard matches 3.. run scoreboard players add @s weapons.guard 1
function weapons:move/gladius/guard_show
execute rotated ~ 0 positioned ^ ^1.2 ^0.9 unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/156
playsound minecraft:item.shield.block player @a ~ ~ ~ 0.8 1
execute if score @s weapons.node.gladius.retribution matches 1.. if score @s weapons.attack matches 4 run function weapons:node/gladius/retribution/reflect
