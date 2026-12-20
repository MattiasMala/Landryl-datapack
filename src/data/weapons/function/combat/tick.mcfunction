# Combat, every tick: player ids, attack cooldowns, right clicks, the moves in progress and
# their displays, projectiles, training dummies. Numbers and formulas: landryl/combat.py, landryl/moves.py.
from weapons:moves import owned
from landryl.combat import ATTACKS, HOLD_TICKS
from landryl.moves import COMBO_IDLE_TICKS

append function_tag minecraft:tick {"values": [__name__]}

GRAVIS = ATTACKS["gravis"]
PLANTED_FEET = owned("gravis", "planted_feet")

execute as @a unless score @s weapons.pid matches 1.. run function weapons:combat/player/new_pid
scoreboard players remove @a[scores={weapons.cooldown=1..}] weapons.cooldown 1
scoreboard players remove @a[scores={weapons.busy=1..}] weapons.busy 1
scoreboard players remove @a[scores={weapons.guarding=1..}] weapons.guarding 1

# Effects (weapons:vfx): the displays made up to the last tick go on with their animation.
# Before anything makes a new one: a display starts to grow on the tick after it appears.
execute as @e[type=minecraft:item_display, tag=weapons.vfx] at @s run function weapons:vfx/tick

# Training dummies and their click boxes: a right click aimed at a dummy never reaches the
# item, the box around the dummy counts it as a use instead (weapons:combat/dummy/tick). The
# boxes first: each follows its dummy before the dummies look for a box they miss.
execute as @e[type=minecraft:interaction, tag=weapons.dummy.click] at @s run function weapons:combat/dummy/box
execute as @e[type=minecraft:armor_stand, tag=weapons.dummy] at @s run function weapons:combat/dummy/tick

# Right click: the weapon's base item (carrot_on_a_stick) counts every use in weapons.use; the
# game repeats the use every 4 ticks while the button is held. A use keeps the player
# "holding" for HOLD_TICKS (weapons.held_for: for how many ticks now): while holding, the
# weapon attacks every time its cooldown ends (weapons:combat/attack).
scoreboard players set @a[scores={weapons.use=1..}] weapons.holding HOLD_TICKS
scoreboard players set @a[scores={weapons.use=1..}] weapons.use 0
scoreboard players remove @a[scores={weapons.holding=1..}] weapons.holding 1
scoreboard players add @a[scores={weapons.holding=1..}] weapons.held_for 1
scoreboard players set @a[scores={weapons.holding=..0}] weapons.held_for 0
# Abilities (weapons:ability/*): the ones held, the timers, what they left in the world
function weapons:ability/tick
execute as @a[scores={weapons.holding=1..}, gamemode=!spectator] at @s run function weapons:combat/attack

# Moves (weapons:move/*): the display left by a move that is over, then the move in progress
# of each player (in this order: a move that ends now leaves its display from the next tick).
# A display whose player is gone is removed; a weapon still hidden in the hand of a player
# with no move is shown again.
execute as @a[scores={weapons.move=0, weapons.linger=1..}] at @s run function weapons:move/linger
execute as @a[scores={weapons.move=1..}] at @s run function weapons:move/tick
scoreboard players remove @e[type=minecraft:item_display, tag=weapons.display] weapons.life 1
kill @e[type=minecraft:item_display, tag=weapons.display, scores={weapons.life=..0}]
execute as @a unless score @s weapons.move matches 1.. unless score @s weapons.linger matches 1.. if items entity @s weapon.mainhand *[minecraft:custom_model_data, minecraft:custom_data~{weapon: {}}] run item modify entity @s weapon.mainhand weapons:move/show
# the images of players (mannequins) whose body plays an animation (weapons:moves image_plays):
# their weapon displays go through the move with them
execute as @e[type=minecraft:mannequin, scores={weapons.body_t=1..}] at @s run function weapons:move/image/pass
# the attacks in a row start again after COMBO_IDLE_TICKS without attacking
scoreboard players add @a[scores={weapons.combo=1..}] weapons.combo_idle 1
execute as @a[scores={weapons.combo_idle=(COMBO_IDLE_TICKS)..}] run function weapons:move/idle
# Planted Feet (weapons:move/gravis/attack): sneaking with a Gravis weapon, nothing pushes the player
execute as @a[scores={weapons.attack=(GRAVIS)}] if score @s PLANTED_FEET matches 1.. run function weapons:move/gravis/feet

execute as @e[type=#weapons:projectile, tag=weapons.projectile] at @s run function weapons:combat/projectile/tick

# The weight of the blows of this tick (weapons:impact/*): the views they shake, and the
# broken ground whose time is over
function weapons:impact/tick
# The most displays of the look of the damage (the option #display_limit: the heaved ground, the
# cracks), after a tick that made some: the oldest go (weapons:vfx/limit)
execute if score #damage_look.made weapons.calc matches 1 run function weapons:vfx/limit

# the numbers of a training dummy, for a player who looks at one
execute as @a at @s if entity @e[type=armor_stand,tag=weapons.dummy,distance=..32] run function weapons:combat/dummy/look
