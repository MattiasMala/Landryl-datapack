# As a player, every tick (weapons:tick, before the held item is checked): the keys of the
# abilities (docs/spells, the loadout: G, weapons:loadout/*).
#   Left click  weapons:ability/key/left, run by the enchantment weapons:motion at each stab of
#               the weapon (every weapon is a piercing weapon that hits nothing: landryl/weapon.py)
#   Q           the weapon dropped from the selected hotbar slot comes back into it, and slot 2
#   F           the weapon swapped into the off hand goes back where it was, and slot 3
#   Shift       held ULTIMATE_HOLD ticks with a weapon and the attack button not held: slot 4,
#               the ultimate in use; once per press. While it is held with that ultimate ready
#               its charge is shown around the player (weapons:ability/charge/*)
# A weapon dropped or swapped from the inventory screen comes back too, and casts nothing unless
# it came from the selected hotbar slot.
from landryl.abilities import ULTIMATE_HOLD

# no key asks for an ability yet this tick (#key: weapons:ability/slot/<n>, weapons:ability/cast)
scoreboard players set #key weapons.calc 0
execute if score @s weapons.dropped matches 1.. run function weapons:ability/key/dropped
execute if items entity @s weapon.offhand *[minecraft:custom_data~{weapon: {}}] run function weapons:ability/key/swapped
scoreboard players add @s weapons.sneak_t 0
execute unless predicate weapons:sneaking run scoreboard players set @s weapons.sneak_t 0
execute unless score @s weapons.attack matches 1.. run scoreboard players set @s weapons.sneak_t 0
execute if predicate weapons:sneaking if score @s weapons.holding matches 1.. run scoreboard players set @s weapons.sneak_t -1
execute if predicate weapons:sneaking if score @s weapons.attack matches 1.. if score @s weapons.sneak_t matches 0.. run scoreboard players add @s weapons.sneak_t 1
execute if score @s weapons.sneak_t matches 1 run function weapons:ability/charge/begin
execute if score @s weapons.charging matches 1.. run function weapons:ability/charge/held
execute if score @s weapons.sneak_t matches (ULTIMATE_HOLD) run function weapons:ability/key/ultimate

# As a player who left clicked with a weapon of the pack
function weapons:ability/key/left:
    execute if score @s weapons.attack matches 1.. run function weapons:ability/slot/1

function weapons:ability/key/ultimate:
    scoreboard players set @s weapons.sneak_t -1
    function weapons:ability/slot/4

# --- Q: the weapons of the pack this player threw (an item entity whose Thrower is them) go back
# into the slot each came from (custom_data weapon.slot, written by weapons:tick)
function weapons:ability/key/dropped:
    scoreboard players set @s weapons.dropped 0
    data remove storage weapons:tmp key
    data modify storage weapons:tmp key.me set from entity @s UUID
    execute store result storage weapons:tmp key.selected int 1 run data get entity @s SelectedItemSlot
    tag @s add weapons.dropper
    execute as @e[type=minecraft:item, distance=..8] if items entity @s contents *[minecraft:custom_data~{weapon: {}}] if function weapons:ability/key/thrown run function weapons:ability/key/return
    tag @s remove weapons.dropper

# as an item entity: 1 when the dropper threw it
function weapons:ability/key/thrown:
    data modify storage weapons:tmp key.thrower set from entity @s Thrower
    execute store success score #other weapons.calc run data modify storage weapons:tmp key.thrower set from storage weapons:tmp key.me
    execute if score #other weapons.calc matches 0 run return 1
    return 0

# as the item entity of a weapon the dropper threw
function weapons:ability/key/return:
    data modify storage weapons:tmp key.slot set from entity @s Item.components."minecraft:custom_data".weapon.slot
    tag @s add weapons.returning
    execute as @a[tag=weapons.dropper, limit=1] run function weapons:ability/key/put with storage weapons:tmp key
    tag @s remove weapons.returning

# Macro {slot, selected}: as the dropper. A slot taken meanwhile leaves the weapon at their feet,
# ready to be picked up
function weapons:ability/key/put:
    $execute if items entity @s $(slot) * run return run function weapons:ability/key/at_feet
    $item replace entity @s $(slot) from entity @e[type=minecraft:item, tag=weapons.returning, limit=1] contents
    kill @e[type=minecraft:item, tag=weapons.returning]
    $execute if data storage weapons:tmp key{slot: "hotbar.$(selected)"} run function weapons:ability/slot/2

function weapons:ability/key/at_feet:
    tp @e[type=minecraft:item, tag=weapons.returning] @s
    data modify entity @e[type=minecraft:item, tag=weapons.returning, limit=1] PickupDelay set value 0s

# --- F: the weapon goes back from the off hand into its slot, and what was in that slot back
# into the off hand
function weapons:ability/key/swapped:
    data remove storage weapons:tmp key
    data modify storage weapons:tmp key.slot set from entity @s equipment.offhand.components."minecraft:custom_data".weapon.slot
    execute store result storage weapons:tmp key.selected int 1 run data get entity @s SelectedItemSlot
    summon minecraft:item_display ~ ~ ~ {Tags: ["weapons.swap"]}
    item replace entity @e[type=minecraft:item_display, tag=weapons.swap, limit=1, sort=nearest] contents from entity @s weapon.offhand
    function weapons:ability/key/swap_back with storage weapons:tmp key
    kill @e[type=minecraft:item_display, tag=weapons.swap]

# Macro {slot, selected}
function weapons:ability/key/swap_back:
    $item replace entity @s weapon.offhand from entity @s $(slot)
    $item replace entity @s $(slot) from entity @e[type=minecraft:item_display, tag=weapons.swap, limit=1, sort=nearest] contents
    $execute if data storage weapons:tmp key{slot: "hotbar.$(selected)"} run function weapons:ability/slot/3
