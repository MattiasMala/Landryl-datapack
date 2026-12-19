execute as @a if score @s weapons.pid = #wild.owner weapons.calc run tag @s add weapons.wild_master
function weapons:node/telum/wild_call/follow
tag @a[tag=weapons.wild_master] remove weapons.wild_master
