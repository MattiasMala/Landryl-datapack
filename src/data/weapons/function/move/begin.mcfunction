# As a player, at the start of a move: weapons.move and weapons.busy were just set by
# weapons:move/start/<move>. In (scores of weapons.calc; weapons:move/defaults gives a plain attack):
#   #cool      the cooldown of the weapon × this (thousandths); 0: no cooldown starts
#   #m.factor  the damage of the move (thousandths)
#   #m.level   charge level        #m.flag  a value the move reads
#   #body      the number of the animation of the body the move plays (landryl/body.py); 0: none
# The weapon in the hand is hidden: the display of the move shows it (weapons:move/tick). A
# move that moves the body also writes, in the flags that hide the weapon, which animation and
# that it starts now (weapons:move/body); any other move leaves the flag that hides, alone.
scoreboard players set @s weapons.move_t 0
scoreboard players set @s weapons.linger 0
scoreboard players set @s weapons.combo_idle 0
scoreboard players set #began weapons.calc 1
scoreboard players operation @s weapons.m.factor = #m.factor weapons.calc
scoreboard players operation @s weapons.m.level = #m.level weapons.calc
scoreboard players operation @s weapons.m.flag = #m.flag weapons.calc
execute if score #cool weapons.calc matches 1.. run function weapons:move/cooldown
execute if score #body weapons.calc matches 1.. run function weapons:move/body
execute unless score #body weapons.calc matches 1.. unless items entity @s weapon.mainhand *[minecraft:custom_model_data={flags:[true]}] run item modify entity @s weapon.mainhand weapons:move/hide
