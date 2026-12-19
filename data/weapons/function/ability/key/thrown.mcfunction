data modify storage weapons:tmp key.thrower set from entity @s Thrower
execute store success score #other weapons.calc run data modify storage weapons:tmp key.thrower set from storage weapons:tmp key.me
execute if score #other weapons.calc matches 0 run return 1
return 0
