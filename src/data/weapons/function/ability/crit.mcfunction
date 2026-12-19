# As an enemy about to take a hit that is not a critical hit (weapons:combat/hit, a mark_hit
# hook; module weapons:abilities make_crit): the hit becomes one, with the critical damage of
# who dealt it (#p.critx, thousandths).
scoreboard players operation #hit_damage weapons.calc *= #p.critx weapons.calc
scoreboard players operation #hit_damage weapons.calc /= #thousand weapons.calc
scoreboard players set #hit_crit weapons.calc 1
