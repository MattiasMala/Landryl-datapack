# As a player, at their position: puts their display (weapons.mine) at the eyes, LEAD_TICKS
# of the player's movement ahead (the movement of this tick, thousandths of a block), turned
# from the view by the yaw and pitch of weapons:tmp lead. A jump of more than JUMP is a
# teleport, not a movement; the moves that teleport the player say so themselves
# (weapons.jumped, weapons:move/display/moved).
from landryl.moves import LEAD_TICKS

LEAD_SCALE = LEAD_TICKS / 1000
JUMP = 4000
function weapons:move/display/eyes
for axis_name in "xyz":
    NOW = f"#{axis_name}"
    MOVED = f"#d{axis_name}"
    BEFORE = f"weapons.p{axis_name}"
    scoreboard players operation MOVED weapons.calc = NOW weapons.calc
    scoreboard players operation MOVED weapons.calc -= @s BEFORE
    scoreboard players operation @s BEFORE = NOW weapons.calc
    execute unless score MOVED weapons.calc matches (-JUMP)..(JUMP) run scoreboard players set MOVED weapons.calc 0
    execute if score @s weapons.jumped matches 1.. run scoreboard players set MOVED weapons.calc 0
    execute store result storage weapons:tmp f"lead.{axis_name}" double LEAD_SCALE run scoreboard players get MOVED weapons.calc
scoreboard players set @s weapons.jumped 0
function weapons:move/display/place with storage weapons:tmp lead
