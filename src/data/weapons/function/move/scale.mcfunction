# The damage in #p.damage and its base element parts (#p.<element>) × #s.factor (thousandths);
# #p.factor, the share of the weapon's hit, follows.
from landryl.identifications import BASE_ELEMENTS

scoreboard players operation #p.damage weapons.calc *= #s.factor weapons.calc
scoreboard players operation #p.damage weapons.calc /= #thousand weapons.calc
scoreboard players operation #p.factor weapons.calc *= #s.factor weapons.calc
scoreboard players operation #p.factor weapons.calc /= #thousand weapons.calc
for elem in BASE_ELEMENTS:
    scoreboard players operation f"#p.{elem}" weapons.calc *= #s.factor weapons.calc
    scoreboard players operation f"#p.{elem}" weapons.calc /= #thousand weapons.calc
