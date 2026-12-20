execute at @s run tp @s ~ ~ ~ ~ 0
scoreboard players set #drop weapons.calc 6
execute at @s run function weapons:terrain/ground
execute store result score #vfx.pick weapons.calc run random value 0..2
execute if score #vfx.pick weapons.calc matches 0 run function weapons:vfx/set/102
execute if score #vfx.pick weapons.calc matches 1 run function weapons:vfx/set/103
execute if score #vfx.pick weapons.calc matches 2 run function weapons:vfx/set/104
function weapons:ability/range/caster
function weapons:vfx/reach
