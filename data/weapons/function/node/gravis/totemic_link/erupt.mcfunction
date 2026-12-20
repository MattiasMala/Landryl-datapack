scoreboard players operation #slam.at weapons.calc = #slam.eff weapons.calc
function weapons:node/gravis/slam/around
scoreboard players operation #s.factor weapons.calc = #slam.f weapons.calc
scoreboard players set #s.away weapons.calc 1
function weapons:combat/strike
execute positioned ~ ~0.08 ~ run function weapons:node/gravis/totemic_link/erupt/nested_execute_0
function weapons:ability/range/caster
execute if score #range weapons.calc matches ..149 run function weapons:impact/hit/40
execute if score #range weapons.calc matches 150.. run function weapons:impact/hit/53
