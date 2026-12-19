scoreboard players operation #t weapons.calc = @s weapons.t.age
scoreboard players set #n weapons.calc 20
scoreboard players operation #t weapons.calc %= #n weapons.calc
execute unless score #t weapons.calc matches 0 run return 0
execute as @a[tag=weapons.master, limit=1] run function weapons:node/focus/consecrated_ground/mend
