# The hit flags of this tick (set by the advancements weapons:hurt/*) back to 0.
from landryl.combat import HIT_CATEGORIES

for category in HIT_CATEGORIES:
    scoreboard players set @s f"weapons.hit.{category}" 0
scoreboard players set @s weapons.hit_element 0
