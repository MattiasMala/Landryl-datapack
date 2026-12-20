execute unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/97
playsound minecraft:block.anvil.land player @a ~ ~ ~ 0.4 1.6
function weapons:node/gladius/beacon/landed
execute unless score #landed weapons.calc matches 1 run return 0
function weapons:impact/hit/19
execute as @a[tag=weapons.owner, limit=1] run function weapons:ability/gladius/judgment/judge
