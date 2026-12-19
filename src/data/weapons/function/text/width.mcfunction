# Width in pixels of storage weapons:tmp string in the language/landryl font → score #width weapons.calc.
# Digits are not all equally wide ('1' 4px, '4' 6px), so the width is summed character by character.
scoreboard players set #width weapons.calc 0
data modify storage weapons:tmp rest set from storage weapons:tmp string
function weapons:text/width/step
