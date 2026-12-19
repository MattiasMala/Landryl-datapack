execute unless score @s weapons.attack matches 5 run return 0
scoreboard players operation #owner weapons.calc = @s weapons.pid
execute as @e[tag=weapons.thing, tag=weapons.bloodbath] if score @s weapons.t.owner = #owner weapons.calc run tag @s add weapons.own
scoreboard players set #soaked weapons.calc 0
execute at @s if entity @e[tag=weapons.own, distance=..1.5] run scoreboard players set #soaked weapons.calc 1
tag @e[tag=weapons.own] remove weapons.own
execute unless score #soaked weapons.calc matches 1 run return 0
scoreboard players set #t weapons.calc 1200
scoreboard players operation #s.factor weapons.calc *= #t weapons.calc
scoreboard players operation #s.factor weapons.calc /= #thousand weapons.calc
execute at @s positioned ~ ~0.1 ~ run particle minecraft:dust{color: [0.878d, 0.282d, 0.361d], scale: 1.0d} ~ ~ ~ 0.5 0.2 0.5 0 6 force
