# As a player: the test panel of the abilities of the weapon in their hand (the panel of a
# category: weapons:ability/<category>). No key casts an ability yet (not decided): a click on
# its name does, also without the node.
from landryl.combat import ATTACKS

execute unless score @s weapons.attack matches 1.. run return run tellraw @s {text: "Hold a weapon to see the abilities of its category.", color: "red"}
for category_name, attack_kind in ATTACKS.items():
    execute if score @s weapons.attack matches (attack_kind) run return run function f"weapons:ability/{category_name}"
