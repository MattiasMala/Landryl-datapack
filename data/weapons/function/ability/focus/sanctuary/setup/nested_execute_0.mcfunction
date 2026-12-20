function weapons:ability/range/caster
tag @s add weapons.vfx_mount
execute unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/far/91
tag @s remove weapons.vfx_mount
execute unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/92
function weapons:node/focus/lantern/thing
