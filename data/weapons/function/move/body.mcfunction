scoreboard players add @s weapons.body 1
execute unless score @s weapons.body matches 0..1 run scoreboard players set @s weapons.body 0
execute if score #body weapons.calc matches 1..8 run return run function weapons:move/body/1
execute if score #body weapons.calc matches 9..16 run return run function weapons:move/body/9
execute if score #body weapons.calc matches 17..24 run return run function weapons:move/body/17
execute if score #body weapons.calc matches 25..32 run return run function weapons:move/body/25
execute if score #body weapons.calc matches 33..40 run return run function weapons:move/body/33
execute if score #body weapons.calc matches 41..48 run return run function weapons:move/body/41
execute if score #body weapons.calc matches 49..56 run return run function weapons:move/body/49
execute if score #body weapons.calc matches 57..64 run return run function weapons:move/body/57
execute if score #body weapons.calc matches 65..72 run return run function weapons:move/body/65
execute if score #body weapons.calc matches 73..74 run return run function weapons:move/body/73
