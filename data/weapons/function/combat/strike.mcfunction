tag @e[tag=weapons.struck] remove weapons.struck
tag @e[type=minecraft:armor_stand, tag=weapons.target, tag=!weapons.dummy] remove weapons.target
tag @e[tag=weapons.thing, tag=weapons.target] remove weapons.target
tag @e[tag=weapons.companion, tag=weapons.target] remove weapons.target
scoreboard players set #s.dealt weapons.calc 0
execute store result score #s.count weapons.calc if entity @e[tag=weapons.target]
execute if score #s.count weapons.calc matches 0 run return run function weapons:combat/strike/done
function weapons:combat/payload
function weapons:move/scale
scoreboard players operation #p.damage weapons.calc += #s.add weapons.calc
scoreboard players operation #p.knockback weapons.calc += #s.push weapons.calc
tag @s add weapons.owner
execute unless score #s.away weapons.calc matches 1 rotated ~ 0 as @e[tag=weapons.target] positioned as @s run function weapons:combat/hit
execute if score #s.away weapons.calc matches 1 as @e[tag=weapons.target] facing entity @s feet rotated ~ 0 positioned as @s run function weapons:combat/hit
tag @s remove weapons.owner
tag @e[tag=weapons.target] add weapons.struck
tag @e[tag=weapons.target] remove weapons.target
function weapons:combat/strike/done
