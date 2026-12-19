function weapons:ability/range/caster
scoreboard players operation #reach weapons.calc = @s weapons.a.hallowed_ground.wider
scoreboard players operation #reach weapons.calc *= #thousand weapons.calc
scoreboard players add #reach weapons.calc 4000
data modify storage weapons:tmp ranged set value {to: "weapons.target"}
function weapons:ability/around/far
tag @e[tag=weapons.target, tag=weapons.struck] remove weapons.target
execute unless entity @e[tag=weapons.target] run return 0
scoreboard players set #s.factor weapons.calc 400
scoreboard players set #s.push weapons.calc 0
execute as @a[tag=weapons.master, limit=1] run function weapons:combat/strike
execute at @e[tag=weapons.struck] positioned ~ ~1 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/56
