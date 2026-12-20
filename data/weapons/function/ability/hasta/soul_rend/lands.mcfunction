execute unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/260
playsound minecraft:entity.wither.hurt player @a ~ ~ ~ 0.3 1.8
execute unless score #landed weapons.calc matches 1 run return 0
function weapons:impact/hit/69
scoreboard players operation #heal weapons.calc = #dealt weapons.calc
scoreboard players set #t weapons.calc 3
scoreboard players operation #heal weapons.calc /= #t weapons.calc
execute as @a[tag=weapons.owner, limit=1] at @s run function weapons:ability/hasta/soul_rend/lands/nested_execute_0
