# Input: storage weapons:tmp string (value), weapons:tmp color, score #free (px from the label to the edge).
# Output: storage weapons:tmp line = {text:"", extra:[spaces..., {text:<string>}]} with the value
# aligned to the right edge. The space is made of space-font characters of 256, 128 … 1 px.
# Same algorithm as align_right_line in landryl/weapon.py (used for previews).
from landryl.weapon import F_TEXT, SPACE_BITS, s

function weapons:text/width
scoreboard players operation #px weapons.calc = #free weapons.calc
scoreboard players operation #px weapons.calc -= #width weapons.calc
data modify storage weapons:tmp line set value {text: "", extra: []}
for bit in SPACE_BITS:
    SPACE = s(bit)
    execute if score #px weapons.calc matches (bit).. run data modify storage weapons:tmp line.extra append value SPACE
    execute if score #px weapons.calc matches (bit).. run scoreboard players remove #px weapons.calc bit
VALUE = {"text": "", "font": F_TEXT}
data modify storage weapons:tmp line.extra append value VALUE
data modify storage weapons:tmp line.extra[-1].text set from storage weapons:tmp string
data modify storage weapons:tmp line.extra[-1].color set from storage weapons:tmp color
