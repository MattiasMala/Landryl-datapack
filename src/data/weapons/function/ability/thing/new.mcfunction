# As the new thing an ability leaves in the world (module weapons:abilities spawn; rotation =
# that of the command): its kind, its life in ticks, its owner.
tp @s ~ ~ ~ ~ ~
tag @s add weapons.thing
scoreboard players operation @s weapons.t.kind = #t.kind weapons.calc
scoreboard players operation @s weapons.t.life = #t.life weapons.calc
scoreboard players operation @s weapons.t.owner = #t.owner weapons.calc
scoreboard players set @s weapons.t.age 0
scoreboard players set @s weapons.t.a 0
scoreboard players set @s weapons.t.b 0
scoreboard players set @s weapons.t.target 0
