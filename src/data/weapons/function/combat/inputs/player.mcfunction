# As a player: inputs of weapons:combat/damage from the held weapon's scores (weapons.id.*,
# weapons.damage.*, weapons.pieces.*, weapons.enchantment.*, filled by weapons:player/recompute).
from landryl.combat import DAMAGE_INPUTS
from landryl.identifications import DAMAGE_TYPES

for input_key in DAMAGE_INPUTS:
    scoreboard players operation f"#in.{input_key}" weapons.calc = @s f"weapons.id.{input_key}"
for elem in DAMAGE_TYPES:
    scoreboard players operation f"#in.pieces.{elem}" weapons.calc = @s f"weapons.pieces.{elem}"
    scoreboard players operation f"#in.min.{elem}" weapons.calc = @s f"weapons.damage.{elem}.min"
    scoreboard players operation f"#in.max.{elem}" weapons.calc = @s f"weapons.damage.{elem}.max"
# Sharpness and Power are one bonus: the higher level counts
scoreboard players operation #in.sharp weapons.calc = @s weapons.enchantment.sharpness
scoreboard players operation #in.sharp weapons.calc > @s weapons.enchantment.power
