execute anchored eyes positioned ^ ^ ^ anchored feet run function weapons:move/area/line_20
scoreboard players set #s.factor weapons.calc 1000
scoreboard players set #s.push weapons.calc 0
function weapons:move/strike
playsound minecraft:block.amethyst_block.resonate player @a ~ ~ ~ 0.5 1.6
execute if score @s weapons.node.focus.refraction matches 1.. run function weapons:node/focus/refraction/beam
