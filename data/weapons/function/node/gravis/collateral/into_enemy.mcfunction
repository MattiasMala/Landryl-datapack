scoreboard players set @s weapons.a.collateral.flung 1
execute at @e[tag=weapons.target, limit=1] positioned ~ ~1 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/2
function weapons:impact/hit/40
execute as @a[tag=weapons.thrower, limit=1] run function weapons:node/gravis/collateral/strike
