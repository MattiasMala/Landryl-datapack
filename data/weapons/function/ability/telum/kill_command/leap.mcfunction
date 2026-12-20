execute if entity @s[tag=weapons.wolf] run function weapons:ability/telum/kill_command/wolf
execute if entity @s[tag=weapons.hawk] run function weapons:ability/telum/kill_command/hawk
execute if entity @s[tag=weapons.wild_ally] run function weapons:node/telum/wild_call/leap
execute positioned ~ ~1 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/311
