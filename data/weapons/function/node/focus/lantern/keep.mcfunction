execute unless block ~ ~ ~ minecraft:light run return run kill @s
scoreboard players operation #lum.by weapons.calc = @s weapons.a.lantern.by
scoreboard players set #lum.kept weapons.calc 0
execute as @a if score @s weapons.pid = #lum.by weapons.calc if score @s weapons.attack matches 1 if score @s weapons.node.focus.lantern matches 1.. run scoreboard players set #lum.kept weapons.calc 1
execute unless score #lum.kept weapons.calc matches 1 run return run function weapons:node/focus/lantern/out
scoreboard players remove @s weapons.a.lantern 1
execute unless score @s weapons.a.lantern matches 1.. run return run function weapons:node/focus/lantern/out
scoreboard players operation #t weapons.calc = @s weapons.a.lantern
scoreboard players set #n weapons.calc 20
scoreboard players operation #t weapons.calc %= #n weapons.calc
execute if score #t weapons.calc matches 0 run particle minecraft:dust{color: [0.949d, 0.831d, 0.416d], scale: 1.0d} ~ ~0.3 ~ 0.4 0.2 0.4 0 1 force
