execute store result score #vfx.pick weapons.calc run random value 0..2
execute if score #vfx.pick weapons.calc matches 0 run function weapons:vfx/set/96
execute if score #vfx.pick weapons.calc matches 1 run function weapons:vfx/set/97
execute if score #vfx.pick weapons.calc matches 2 run function weapons:vfx/set/98
