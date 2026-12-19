execute unless score @s weapons.node.focus.lantern matches 1.. run return 0
execute unless score @s weapons.attack matches 1 run return 0
scoreboard players set #t.life weapons.calc 600
function weapons:ability/duration/life
scoreboard players operation #lum.me weapons.calc = @s weapons.pid
scoreboard players set #lum.lit weapons.calc 0
execute as @e[type=minecraft:marker, tag=weapons.lum.lit, distance=..1.5] if score @s weapons.a.lantern.by = #lum.me weapons.calc run function weapons:node/focus/lantern/refresh
execute if score #lum.lit weapons.calc matches 1 run return 0
execute if block ~ ~ ~ minecraft:air run return run function weapons:node/focus/lantern/set
execute positioned ~ ~1 ~ if block ~ ~ ~ minecraft:air run function weapons:node/focus/lantern/set
