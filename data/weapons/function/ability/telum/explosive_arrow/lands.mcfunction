execute if score #landed weapons.calc matches 1 run tag @e[tag=weapons.target, sort=nearest, limit=1] add weapons.stuck
execute as @a[tag=weapons.owner, limit=1] run function weapons:ability/telum/explosive_arrow/stick
tag @e[tag=weapons.stuck] remove weapons.stuck
