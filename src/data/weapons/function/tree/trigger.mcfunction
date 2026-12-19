# As a player whose trigger weapons.tree is above 0: a click in a skill tree dialog, or
# /trigger weapons.tree typed by hand. Values (landryl/tree.py):
#   1                     the list of trees
#   1000 + 10·t           tree t (1 Acies … 6 Focus)
#   2000 + t              tree t: every level of every node taken back
#   10000 + 100·t + n     a click on node n of tree t: buys its next level, or picks the ultimate in use
# Any other value does nothing. The functions check every request again, since a player can
# type any value.
from weapons:tree import load_trees
from landryl.tree import LIST_VALUE, TRIGGER, click_value, open_value, reset_value

scoreboard players operation #action weapons.calc = @s TRIGGER
scoreboard players set @s TRIGGER 0
scoreboard players enable @s TRIGGER

TREE_SET = load_trees()
if TREE_SET:
    execute if score #action weapons.calc matches (LIST_VALUE) run return run function weapons:tree/list
for definition in TREE_SET.values():
    CATEGORY = definition.category
    OPEN_VALUE = open_value(definition)
    execute if score #action weapons.calc matches (OPEN_VALUE) run return run function f"weapons:tree/{CATEGORY}/open"
    RESET_VALUE = reset_value(definition)
    execute if score #action weapons.calc matches (RESET_VALUE) run return run function f"weapons:tree/{CATEGORY}/reset"
    for entry in definition.entries:
        CLICK_VALUE = click_value(definition, entry)
        execute if score #action weapons.calc matches (CLICK_VALUE) run return run function f"weapons:tree/{CATEGORY}/node/{entry.key}/click"
