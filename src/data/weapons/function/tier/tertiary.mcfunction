# Macro with the armour model's skills {tertiary_min, tertiary_max}: the tertiary points rolled
# again in the new tier's range (the stat stays).
$execute store result storage weapons:tmp instance.skills.tertiary_points int 1 run random value $(tertiary_min)..$(tertiary_max)
