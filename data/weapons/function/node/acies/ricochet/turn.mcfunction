execute store result storage weapons:tmp ricochet.yaw double 0.001 run scoreboard players get #ricochet.yaw weapons.calc
execute store result storage weapons:tmp ricochet.pitch double 0.001 run scoreboard players get #ricochet.pitch weapons.calc
execute positioned ^ ^ ^-0.5 run function weapons:node/acies/ricochet/spin with storage weapons:tmp ricochet
return 1
