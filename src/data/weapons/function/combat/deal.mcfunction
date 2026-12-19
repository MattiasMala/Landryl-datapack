# As an enemy: takes #amount virtual damage (type weapons:main_attack) from the player tagged
# weapons.owner (credit for the kill, mobs get angry at them), or from nobody when offline.
# A mob's virtual health is its vanilla health × HEALTH_SCALE, so it takes #amount / HEALTH_SCALE.
from landryl.combat import HEALTH_SCALE

DEAL_SCALE = 1 / HEALTH_SCALE
execute store result storage weapons:tmp deal.amount float DEAL_SCALE run scoreboard players get #amount weapons.calc
execute if entity @a[tag=weapons.owner] run return run function weapons:combat/deal/by_owner with storage weapons:tmp deal
function weapons:combat/deal/alone with storage weapons:tmp deal
