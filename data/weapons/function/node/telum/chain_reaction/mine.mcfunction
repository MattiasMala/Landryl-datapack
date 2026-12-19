execute if score @s weapons.t.age >= @s weapons.t.life run return 0
execute if entity @a[tag=weapons.master] run return run function weapons:ability/telum/blast_mine/blow
execute as @a if score @s weapons.pid = #chain.owner weapons.calc run tag @s add weapons.master
function weapons:ability/telum/blast_mine/blow
tag @a[tag=weapons.master] remove weapons.master
