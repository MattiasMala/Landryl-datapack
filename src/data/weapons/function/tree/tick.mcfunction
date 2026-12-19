# Every tick: the trigger weapons.tree stays enabled for every player (a trigger locks itself
# when used), and a player who used it (a click in a skill tree dialog, or /trigger
# weapons.tree) is handled by weapons:tree/trigger.
from landryl.tree import TRIGGER

append function_tag minecraft:tick {"values": [__name__]}

scoreboard players enable @a TRIGGER
execute as @a[scores={TRIGGER=1..}] at @s run function weapons:tree/trigger
