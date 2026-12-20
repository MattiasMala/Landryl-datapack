tag @s remove weapons.sighting
scoreboard players set #sight weapons.calc 64
scoreboard players set #sight.wall weapons.calc 0
execute facing entity @s eyes if function weapons:terrain/sight/weapons/refracting/step run return 1
scoreboard players set #sight weapons.calc 64
scoreboard players set #sight.wall weapons.calc 0
execute facing entity @s feet if function weapons:terrain/sight/weapons/refracting/step run return 1
tag @s add weapons.unseen
return 0
