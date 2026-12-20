scoreboard players operation #slam.at weapons.calc = @s weapons.t.a
function weapons:node/gravis/slam/around
scoreboard players set #s.factor weapons.calc 500
scoreboard players set #s.push weapons.calc 0
scoreboard players set #s.away weapons.calc 1
execute as @a[tag=weapons.master, limit=1] run function weapons:combat/strike
scoreboard players set #main weapons.calc 0
execute positioned ~ ~0.08 ~ run function weapons:node/gravis/aftershock/shake/nested_execute_0
function weapons:ability/range/caster
execute if score #range weapons.calc matches ..149 run function weapons:impact/hit/40
execute if score #range weapons.calc matches 150.. run function weapons:impact/hit/53
