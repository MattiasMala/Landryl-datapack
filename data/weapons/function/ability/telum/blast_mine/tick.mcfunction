execute if score @s weapons.t.age matches ..10 run return 0
execute unless entity @a[tag=weapons.master, predicate=weapons:sneaking] run return 0
function weapons:ability/telum/blast_mine/blow
