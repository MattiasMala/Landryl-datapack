execute if entity @s[tag=weapons.wound] run return 0
execute if entity @s[tag=weapons.lunging] run return 0
scoreboard players operation #t weapons.calc = @s weapons.t.age
scoreboard players set #n weapons.calc 12
scoreboard players operation #t weapons.calc %= #n weapons.calc
execute if score #t weapons.calc matches 0 run item modify entity @s contents weapons:vfx/frame_0
execute if score #t weapons.calc matches 6 run item modify entity @s contents weapons:vfx/frame_1
