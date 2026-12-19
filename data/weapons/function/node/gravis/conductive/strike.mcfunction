scoreboard players operation #s.factor weapons.calc = #slam.f weapons.calc
function weapons:combat/strike
execute at @e[tag=weapons.jumped] positioned ~ ~1 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/196
