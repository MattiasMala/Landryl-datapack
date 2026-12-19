execute anchored eyes positioned ^ ^ ^ run tp @e[type=minecraft:item_display, tag=weapons.mine, limit=1] ~ ~ ~
data modify storage weapons:tmp where set from entity @e[type=minecraft:item_display, tag=weapons.mine, limit=1] Pos
execute store result score #x weapons.calc run data get storage weapons:tmp where[0] 1000
execute store result score #y weapons.calc run data get storage weapons:tmp where[1] 1000
execute store result score #z weapons.calc run data get storage weapons:tmp where[2] 1000
