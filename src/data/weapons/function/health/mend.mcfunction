# As a player: heals #heal virtual health, × (1 + Healing Efficiency + 3% per Light piece).
# The health never goes over the max (weapons:health/player, every tick).
from landryl.combat import LIGHT_HEAL

# what the abilities and the nodes of the player do to the heal (hook heal)
function weapons:ability/heal
scoreboard players operation #t weapons.calc = @s weapons.id.healingEfficiency
scoreboard players operation #t weapons.calc *= #ten weapons.calc
scoreboard players set #light weapons.calc LIGHT_HEAL
scoreboard players operation #light weapons.calc *= @s weapons.pieces.light
scoreboard players operation #t weapons.calc += #light weapons.calc
scoreboard players add #t weapons.calc 1000
scoreboard players operation #heal weapons.calc *= #t weapons.calc
scoreboard players operation #heal weapons.calc /= #thousand weapons.calc
scoreboard players operation @s weapons.hp += #heal weapons.calc
