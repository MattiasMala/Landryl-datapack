# With weapons:tmp model: fails when it is an Apex item and the player already wears one (only
# the first counts); otherwise counts it.
execute if data storage weapons:tmp model{fixed: 1b} if score #apex weapons.calc matches 1.. run return fail
execute if data storage weapons:tmp model{fixed: 1b} run scoreboard players add #apex weapons.calc 1
return 1
