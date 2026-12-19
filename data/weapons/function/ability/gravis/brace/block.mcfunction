execute unless function weapons:ability/front run return 0
scoreboard players operation @s weapons.a.blocked += #damage weapons.calc
scoreboard players set #damage weapons.calc 0
execute rotated ~ 0 positioned ^ ^1.2 ^1 unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/180
playsound minecraft:item.shield.block player @a ~ ~ ~ 0.9 0.9
function weapons:impact/hit/30
