execute unless score #landed weapons.calc matches 1 run return 0
function weapons:impact/hit/1
tag @e[tag=weapons.target, sort=nearest, limit=1] add weapons.hooked
execute as @a[tag=weapons.owner, limit=1] at @s run function weapons:ability/hasta/harpoon/reel
tag @e[tag=weapons.hooked] remove weapons.hooked
