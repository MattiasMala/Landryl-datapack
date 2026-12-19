# Adds to #width the width of the character in storage weapons:tmp char (table taken from the font at build time).
from weapons:forge import character_widths

for character, pixels in character_widths().items():
    CHAR_FILTER = f'{{char:"{character}"}}'
    execute if data storage weapons:tmp CHAR_FILTER run return run scoreboard players add #width weapons.calc pixels
