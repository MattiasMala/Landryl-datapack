scoreboard players operation #owner weapons.calc = @s weapons.t.owner
execute as @e[type=minecraft:mannequin, tag=weapons.lure] if score @s weapons.t.owner = #owner weapons.calc run tag @s add weapons.sought
execute unless entity @e[tag=weapons.sought] run scoreboard players set @s weapons.t.b 0
