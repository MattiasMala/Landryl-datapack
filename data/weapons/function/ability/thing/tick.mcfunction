scoreboard players add @s weapons.t.age 1
scoreboard players operation #owner weapons.calc = @s weapons.t.owner
execute as @a if score @s weapons.pid = #owner weapons.calc run tag @s add weapons.master
execute unless entity @a[tag=weapons.master] run return run function weapons:ability/thing/remove
execute if score @s weapons.t.kind matches 1 run function weapons:ability/acies/shadow_double/tick
execute if score @s weapons.t.kind matches 2 run function weapons:ability/acies/nightfall/tick
execute if score @s weapons.t.kind matches 6 run function weapons:node/acies/scavenger/tick
execute if score @s weapons.t.kind matches 7 run function weapons:node/acies/echo_of_night/tick
execute if score @s weapons.t.kind matches 8 run function weapons:node/acies/dark_pool/tick
execute if score @s weapons.t.kind matches 9 run function weapons:ability/focus/flame_wall/tick
execute if score @s weapons.t.kind matches 12 run function weapons:ability/focus/blink/tick
execute if score @s weapons.t.kind matches 13 run function weapons:ability/focus/arcane_orb/tick
execute if score @s weapons.t.kind matches 14 run function weapons:ability/focus/sanctuary/tick
execute if score @s weapons.t.kind matches 15 run function weapons:ability/focus/meteor/fall
execute if score @s weapons.t.kind matches 16 run function weapons:ability/focus/meteor/burn
execute if score @s weapons.t.kind matches 17 run function weapons:node/focus/steam/tick
execute if score @s weapons.t.kind matches 19 run function weapons:node/focus/leyline/circle
execute if score @s weapons.t.kind matches 20 run function weapons:node/focus/consecrated_ground/tick
execute if score @s weapons.t.kind matches 21 run function weapons:ability/gladius/consecration/tick
execute if score @s weapons.t.kind matches 22 run function weapons:node/gladius/beacon/tick
execute if score @s weapons.t.kind matches 23 run function weapons:ability/gravis/ancestral_totem/tick
execute if score @s weapons.t.kind matches 25 run function weapons:node/gravis/ragdoll/fly
execute if score @s weapons.t.kind matches 30 run function weapons:ability/hasta/wildfire_trap/watch
execute if score @s weapons.t.kind matches 31 run function weapons:ability/hasta/wildfire_trap/burn
execute if score @s weapons.t.kind matches 32 run function weapons:ability/hasta/spearfield/tick
execute if score @s weapons.t.kind matches 34 run function weapons:ability/hasta/death_grip/link
execute if score @s weapons.t.kind matches 35 run function weapons:ability/hasta/whirlpool/tick
execute if score @s weapons.t.kind matches 37 run function weapons:ability/hasta/skewer/hold
execute if score @s weapons.t.kind matches 38 run function weapons:ability/hasta/army_of_the_dead/haunt
execute if score @s weapons.t.kind matches 39 run function weapons:ability/hasta/tidal_wave/flow
execute if score @s weapons.t.kind matches 41 run function weapons:node/hasta/soul_lantern/wait
execute if score @s weapons.t.kind matches 42 run function weapons:node/hasta/unhallowed_ground/seethe
execute if score @s weapons.t.kind matches 45 run function weapons:ability/telum/call_wolf/tick
execute if score @s weapons.t.kind matches 46 run function weapons:ability/telum/hawk_strike/tick
execute if score @s weapons.t.kind matches 47 run function weapons:ability/telum/explosive_arrow/tick
execute if score @s weapons.t.kind matches 48 run function weapons:ability/telum/ballista/tick
execute if score @s weapons.t.kind matches 49 run function weapons:ability/telum/blast_mine/tick
execute if score @s weapons.t.kind matches 50 run function weapons:ability/telum/stampede/run
execute if score @s weapons.t.kind matches 51 run function weapons:ability/telum/blast_rain/fall
execute if score @s weapons.t.kind matches 52 run function weapons:node/telum/pin/fly
execute if score @s weapons.t.kind matches 53 run function weapons:node/telum/scorched_earth/tick
execute if score @s weapons.t.kind matches 54 run function weapons:node/telum/salvage/tick
execute if score @s weapons.t.kind matches 55 run function weapons:move/telum/lure_tick
execute if score @s weapons.t.age >= @s weapons.t.life run function weapons:ability/thing/expire
tag @a[tag=weapons.master] remove weapons.master
