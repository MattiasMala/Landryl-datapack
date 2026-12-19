execute store result storage weapons:tmp deal.amount float 0.04 run scoreboard players get #amount weapons.calc
execute if entity @a[tag=weapons.owner] run return run function weapons:combat/deal/by_owner with storage weapons:tmp deal
function weapons:combat/deal/alone with storage weapons:tmp deal
