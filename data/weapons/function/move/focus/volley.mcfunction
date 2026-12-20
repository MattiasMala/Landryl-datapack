execute unless score @s weapons.barrage matches 1.. run return 0
scoreboard players remove @s weapons.barrage 1
function weapons:move/focus/charges
scoreboard players set #main weapons.calc 1
function weapons:combat/payload
scoreboard players set #s.factor weapons.calc 600
function weapons:move/scale
execute if score @s weapons.node.focus.mending_bolt matches 1.. run scoreboard players set #p.mend weapons.calc 40
scoreboard players set #p.trail weapons.calc 1
execute anchored eyes positioned ^ ^ ^0.3 rotated ~ ~ summon minecraft:marker run function weapons:combat/projectile/new
playsound minecraft:entity.evoker.cast_spell player @a ~ ~ ~ 0.5 2
