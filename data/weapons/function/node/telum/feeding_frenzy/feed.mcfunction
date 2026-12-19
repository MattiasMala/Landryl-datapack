scoreboard players operation #feed.owner weapons.calc = @s weapons.t.owner
scoreboard players set #feed weapons.calc 0
execute as @a if score @s weapons.pid = #feed.owner weapons.calc if score @s weapons.node.telum.feeding_frenzy matches 1.. if score @s weapons.attack matches 2 run scoreboard players set #feed weapons.calc 1
execute unless score #feed weapons.calc matches 1 run return 0
execute if data entity @s Health store result entity @s Health float 1 run attribute @s minecraft:max_health get
execute if entity @s[tag=weapons.thing] run scoreboard players add @s weapons.t.life 100
particle minecraft:heart ~ ~0.8 ~ 0.3 0.3 0.3 0 3
