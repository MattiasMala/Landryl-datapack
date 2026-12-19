execute as @e[tag=weapons.mirroring, limit=1] run function weapons:ability/acies/shadow_double/repeat/fan_throw/nested_execute_0
function weapons:combat/payload
scoreboard players set #s.factor weapons.calc 320
function weapons:move/scale
scoreboard players set #p.life weapons.calc 10
function weapons:ability/range/flight
function weapons:ability/homing
execute anchored eyes positioned ^ ^ ^0.3 rotated ~-24 ~ summon minecraft:item_display run function weapons:ability/shot/39
function weapons:ability/range/flight
function weapons:ability/homing
execute anchored eyes positioned ^ ^ ^0.3 rotated ~-12 ~ summon minecraft:item_display run function weapons:ability/shot/39
function weapons:ability/range/flight
function weapons:ability/homing
execute anchored eyes positioned ^ ^ ^0.3 rotated ~ ~ summon minecraft:item_display run function weapons:ability/shot/39
function weapons:ability/range/flight
function weapons:ability/homing
execute anchored eyes positioned ^ ^ ^0.3 rotated ~12 ~ summon minecraft:item_display run function weapons:ability/shot/39
function weapons:ability/range/flight
function weapons:ability/homing
execute anchored eyes positioned ^ ^ ^0.3 rotated ~24 ~ summon minecraft:item_display run function weapons:ability/shot/39
playsound minecraft:item.trident.throw player @a ~ ~ ~ 0.8 1.5
function weapons:impact/hit/5
