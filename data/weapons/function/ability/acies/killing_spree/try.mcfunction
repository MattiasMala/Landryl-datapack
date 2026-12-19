function weapons:move/behind
execute if score #way weapons.calc matches 1 run return run function weapons:ability/acies/killing_spree/stab
tag @e[tag=weapons.aim] add weapons.unway
tag @e[tag=weapons.aim] remove weapons.aim
function weapons:ability/acies/killing_spree/pick
