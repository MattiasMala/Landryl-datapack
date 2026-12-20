execute unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/67
execute positioned ~ ~-0.6 ~ run function weapons:ability/focus/fireball/lands/nested_execute_0
function weapons:ability/range/caster
execute if score #range weapons.calc matches ..83 run function weapons:impact/hit/10
execute if score #range weapons.calc matches 84..116 run function weapons:impact/hit/11
execute if score #range weapons.calc matches 117..149 run function weapons:impact/hit/12
execute if score #range weapons.calc matches 150..183 run function weapons:impact/hit/13
execute if score #range weapons.calc matches 184.. run function weapons:impact/hit/14
function weapons:node/focus/steam/fireball
