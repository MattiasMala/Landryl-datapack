scoreboard players operation #s.factor weapons.calc = @s weapons.a.gathered
scoreboard players set #n weapons.calc 4500
scoreboard players operation #s.factor weapons.calc *= #n weapons.calc
scoreboard players set #n weapons.calc 60
scoreboard players operation #s.factor weapons.calc /= #n weapons.calc
execute if score #s.factor weapons.calc matches ..999 run scoreboard players set #s.factor weapons.calc 1000
execute anchored eyes positioned ^ ^ ^ anchored feet run function weapons:move/area/line_25
function weapons:combat/strike
tag @s add weapons.self
scoreboard players set #blocked weapons.calc 0
execute anchored eyes positioned ^ ^ ^1 unless predicate weapons:free run scoreboard players set #blocked weapons.calc 1
execute unless score #blocked weapons.calc matches 1 anchored eyes positioned ^ ^ ^1 positioned ~-1 ~-1.5 ~-1 run tag @a[dx=1, dy=1, dz=1, tag=!weapons.self, gamemode=!spectator] add weapons.ally
execute unless score #blocked weapons.calc matches 1 anchored eyes positioned ^ ^ ^1 positioned ~-1 ~-1.5 ~-1 run tag @e[dx=1, dy=1, dz=1, tag=weapons.companion] add weapons.ally
execute anchored eyes positioned ^ ^ ^2 unless predicate weapons:free run scoreboard players set #blocked weapons.calc 1
execute unless score #blocked weapons.calc matches 1 anchored eyes positioned ^ ^ ^2 positioned ~-1 ~-1.5 ~-1 run tag @a[dx=1, dy=1, dz=1, tag=!weapons.self, gamemode=!spectator] add weapons.ally
execute unless score #blocked weapons.calc matches 1 anchored eyes positioned ^ ^ ^2 positioned ~-1 ~-1.5 ~-1 run tag @e[dx=1, dy=1, dz=1, tag=weapons.companion] add weapons.ally
execute anchored eyes positioned ^ ^ ^3 unless predicate weapons:free run scoreboard players set #blocked weapons.calc 1
execute unless score #blocked weapons.calc matches 1 anchored eyes positioned ^ ^ ^3 positioned ~-1 ~-1.5 ~-1 run tag @a[dx=1, dy=1, dz=1, tag=!weapons.self, gamemode=!spectator] add weapons.ally
execute unless score #blocked weapons.calc matches 1 anchored eyes positioned ^ ^ ^3 positioned ~-1 ~-1.5 ~-1 run tag @e[dx=1, dy=1, dz=1, tag=weapons.companion] add weapons.ally
execute anchored eyes positioned ^ ^ ^4 unless predicate weapons:free run scoreboard players set #blocked weapons.calc 1
execute unless score #blocked weapons.calc matches 1 anchored eyes positioned ^ ^ ^4 positioned ~-1 ~-1.5 ~-1 run tag @a[dx=1, dy=1, dz=1, tag=!weapons.self, gamemode=!spectator] add weapons.ally
execute unless score #blocked weapons.calc matches 1 anchored eyes positioned ^ ^ ^4 positioned ~-1 ~-1.5 ~-1 run tag @e[dx=1, dy=1, dz=1, tag=weapons.companion] add weapons.ally
execute anchored eyes positioned ^ ^ ^5 unless predicate weapons:free run scoreboard players set #blocked weapons.calc 1
execute unless score #blocked weapons.calc matches 1 anchored eyes positioned ^ ^ ^5 positioned ~-1 ~-1.5 ~-1 run tag @a[dx=1, dy=1, dz=1, tag=!weapons.self, gamemode=!spectator] add weapons.ally
execute unless score #blocked weapons.calc matches 1 anchored eyes positioned ^ ^ ^5 positioned ~-1 ~-1.5 ~-1 run tag @e[dx=1, dy=1, dz=1, tag=weapons.companion] add weapons.ally
execute anchored eyes positioned ^ ^ ^6 unless predicate weapons:free run scoreboard players set #blocked weapons.calc 1
execute unless score #blocked weapons.calc matches 1 anchored eyes positioned ^ ^ ^6 positioned ~-1 ~-1.5 ~-1 run tag @a[dx=1, dy=1, dz=1, tag=!weapons.self, gamemode=!spectator] add weapons.ally
execute unless score #blocked weapons.calc matches 1 anchored eyes positioned ^ ^ ^6 positioned ~-1 ~-1.5 ~-1 run tag @e[dx=1, dy=1, dz=1, tag=weapons.companion] add weapons.ally
execute anchored eyes positioned ^ ^ ^7 unless predicate weapons:free run scoreboard players set #blocked weapons.calc 1
execute unless score #blocked weapons.calc matches 1 anchored eyes positioned ^ ^ ^7 positioned ~-1 ~-1.5 ~-1 run tag @a[dx=1, dy=1, dz=1, tag=!weapons.self, gamemode=!spectator] add weapons.ally
execute unless score #blocked weapons.calc matches 1 anchored eyes positioned ^ ^ ^7 positioned ~-1 ~-1.5 ~-1 run tag @e[dx=1, dy=1, dz=1, tag=weapons.companion] add weapons.ally
execute anchored eyes positioned ^ ^ ^8 unless predicate weapons:free run scoreboard players set #blocked weapons.calc 1
execute unless score #blocked weapons.calc matches 1 anchored eyes positioned ^ ^ ^8 positioned ~-1 ~-1.5 ~-1 run tag @a[dx=1, dy=1, dz=1, tag=!weapons.self, gamemode=!spectator] add weapons.ally
execute unless score #blocked weapons.calc matches 1 anchored eyes positioned ^ ^ ^8 positioned ~-1 ~-1.5 ~-1 run tag @e[dx=1, dy=1, dz=1, tag=weapons.companion] add weapons.ally
execute anchored eyes positioned ^ ^ ^9 unless predicate weapons:free run scoreboard players set #blocked weapons.calc 1
execute unless score #blocked weapons.calc matches 1 anchored eyes positioned ^ ^ ^9 positioned ~-1 ~-1.5 ~-1 run tag @a[dx=1, dy=1, dz=1, tag=!weapons.self, gamemode=!spectator] add weapons.ally
execute unless score #blocked weapons.calc matches 1 anchored eyes positioned ^ ^ ^9 positioned ~-1 ~-1.5 ~-1 run tag @e[dx=1, dy=1, dz=1, tag=weapons.companion] add weapons.ally
execute anchored eyes positioned ^ ^ ^10 unless predicate weapons:free run scoreboard players set #blocked weapons.calc 1
execute unless score #blocked weapons.calc matches 1 anchored eyes positioned ^ ^ ^10 positioned ~-1 ~-1.5 ~-1 run tag @a[dx=1, dy=1, dz=1, tag=!weapons.self, gamemode=!spectator] add weapons.ally
execute unless score #blocked weapons.calc matches 1 anchored eyes positioned ^ ^ ^10 positioned ~-1 ~-1.5 ~-1 run tag @e[dx=1, dy=1, dz=1, tag=weapons.companion] add weapons.ally
execute anchored eyes positioned ^ ^ ^11 unless predicate weapons:free run scoreboard players set #blocked weapons.calc 1
execute unless score #blocked weapons.calc matches 1 anchored eyes positioned ^ ^ ^11 positioned ~-1 ~-1.5 ~-1 run tag @a[dx=1, dy=1, dz=1, tag=!weapons.self, gamemode=!spectator] add weapons.ally
execute unless score #blocked weapons.calc matches 1 anchored eyes positioned ^ ^ ^11 positioned ~-1 ~-1.5 ~-1 run tag @e[dx=1, dy=1, dz=1, tag=weapons.companion] add weapons.ally
execute anchored eyes positioned ^ ^ ^12 unless predicate weapons:free run scoreboard players set #blocked weapons.calc 1
execute unless score #blocked weapons.calc matches 1 anchored eyes positioned ^ ^ ^12 positioned ~-1 ~-1.5 ~-1 run tag @a[dx=1, dy=1, dz=1, tag=!weapons.self, gamemode=!spectator] add weapons.ally
execute unless score #blocked weapons.calc matches 1 anchored eyes positioned ^ ^ ^12 positioned ~-1 ~-1.5 ~-1 run tag @e[dx=1, dy=1, dz=1, tag=weapons.companion] add weapons.ally
execute anchored eyes positioned ^ ^ ^13 unless predicate weapons:free run scoreboard players set #blocked weapons.calc 1
execute unless score #blocked weapons.calc matches 1 anchored eyes positioned ^ ^ ^13 positioned ~-1 ~-1.5 ~-1 run tag @a[dx=1, dy=1, dz=1, tag=!weapons.self, gamemode=!spectator] add weapons.ally
execute unless score #blocked weapons.calc matches 1 anchored eyes positioned ^ ^ ^13 positioned ~-1 ~-1.5 ~-1 run tag @e[dx=1, dy=1, dz=1, tag=weapons.companion] add weapons.ally
execute anchored eyes positioned ^ ^ ^14 unless predicate weapons:free run scoreboard players set #blocked weapons.calc 1
execute unless score #blocked weapons.calc matches 1 anchored eyes positioned ^ ^ ^14 positioned ~-1 ~-1.5 ~-1 run tag @a[dx=1, dy=1, dz=1, tag=!weapons.self, gamemode=!spectator] add weapons.ally
execute unless score #blocked weapons.calc matches 1 anchored eyes positioned ^ ^ ^14 positioned ~-1 ~-1.5 ~-1 run tag @e[dx=1, dy=1, dz=1, tag=weapons.companion] add weapons.ally
execute anchored eyes positioned ^ ^ ^15 unless predicate weapons:free run scoreboard players set #blocked weapons.calc 1
execute unless score #blocked weapons.calc matches 1 anchored eyes positioned ^ ^ ^15 positioned ~-1 ~-1.5 ~-1 run tag @a[dx=1, dy=1, dz=1, tag=!weapons.self, gamemode=!spectator] add weapons.ally
execute unless score #blocked weapons.calc matches 1 anchored eyes positioned ^ ^ ^15 positioned ~-1 ~-1.5 ~-1 run tag @e[dx=1, dy=1, dz=1, tag=weapons.companion] add weapons.ally
execute anchored eyes positioned ^ ^ ^16 unless predicate weapons:free run scoreboard players set #blocked weapons.calc 1
execute unless score #blocked weapons.calc matches 1 anchored eyes positioned ^ ^ ^16 positioned ~-1 ~-1.5 ~-1 run tag @a[dx=1, dy=1, dz=1, tag=!weapons.self, gamemode=!spectator] add weapons.ally
execute unless score #blocked weapons.calc matches 1 anchored eyes positioned ^ ^ ^16 positioned ~-1 ~-1.5 ~-1 run tag @e[dx=1, dy=1, dz=1, tag=weapons.companion] add weapons.ally
execute anchored eyes positioned ^ ^ ^17 unless predicate weapons:free run scoreboard players set #blocked weapons.calc 1
execute unless score #blocked weapons.calc matches 1 anchored eyes positioned ^ ^ ^17 positioned ~-1 ~-1.5 ~-1 run tag @a[dx=1, dy=1, dz=1, tag=!weapons.self, gamemode=!spectator] add weapons.ally
execute unless score #blocked weapons.calc matches 1 anchored eyes positioned ^ ^ ^17 positioned ~-1 ~-1.5 ~-1 run tag @e[dx=1, dy=1, dz=1, tag=weapons.companion] add weapons.ally
execute anchored eyes positioned ^ ^ ^18 unless predicate weapons:free run scoreboard players set #blocked weapons.calc 1
execute unless score #blocked weapons.calc matches 1 anchored eyes positioned ^ ^ ^18 positioned ~-1 ~-1.5 ~-1 run tag @a[dx=1, dy=1, dz=1, tag=!weapons.self, gamemode=!spectator] add weapons.ally
execute unless score #blocked weapons.calc matches 1 anchored eyes positioned ^ ^ ^18 positioned ~-1 ~-1.5 ~-1 run tag @e[dx=1, dy=1, dz=1, tag=weapons.companion] add weapons.ally
execute anchored eyes positioned ^ ^ ^19 unless predicate weapons:free run scoreboard players set #blocked weapons.calc 1
execute unless score #blocked weapons.calc matches 1 anchored eyes positioned ^ ^ ^19 positioned ~-1 ~-1.5 ~-1 run tag @a[dx=1, dy=1, dz=1, tag=!weapons.self, gamemode=!spectator] add weapons.ally
execute unless score #blocked weapons.calc matches 1 anchored eyes positioned ^ ^ ^19 positioned ~-1 ~-1.5 ~-1 run tag @e[dx=1, dy=1, dz=1, tag=weapons.companion] add weapons.ally
execute anchored eyes positioned ^ ^ ^20 unless predicate weapons:free run scoreboard players set #blocked weapons.calc 1
execute unless score #blocked weapons.calc matches 1 anchored eyes positioned ^ ^ ^20 positioned ~-1 ~-1.5 ~-1 run tag @a[dx=1, dy=1, dz=1, tag=!weapons.self, gamemode=!spectator] add weapons.ally
execute unless score #blocked weapons.calc matches 1 anchored eyes positioned ^ ^ ^20 positioned ~-1 ~-1.5 ~-1 run tag @e[dx=1, dy=1, dz=1, tag=weapons.companion] add weapons.ally
execute anchored eyes positioned ^ ^ ^21 unless predicate weapons:free run scoreboard players set #blocked weapons.calc 1
execute unless score #blocked weapons.calc matches 1 anchored eyes positioned ^ ^ ^21 positioned ~-1 ~-1.5 ~-1 run tag @a[dx=1, dy=1, dz=1, tag=!weapons.self, gamemode=!spectator] add weapons.ally
execute unless score #blocked weapons.calc matches 1 anchored eyes positioned ^ ^ ^21 positioned ~-1 ~-1.5 ~-1 run tag @e[dx=1, dy=1, dz=1, tag=weapons.companion] add weapons.ally
execute anchored eyes positioned ^ ^ ^22 unless predicate weapons:free run scoreboard players set #blocked weapons.calc 1
execute unless score #blocked weapons.calc matches 1 anchored eyes positioned ^ ^ ^22 positioned ~-1 ~-1.5 ~-1 run tag @a[dx=1, dy=1, dz=1, tag=!weapons.self, gamemode=!spectator] add weapons.ally
execute unless score #blocked weapons.calc matches 1 anchored eyes positioned ^ ^ ^22 positioned ~-1 ~-1.5 ~-1 run tag @e[dx=1, dy=1, dz=1, tag=weapons.companion] add weapons.ally
execute anchored eyes positioned ^ ^ ^23 unless predicate weapons:free run scoreboard players set #blocked weapons.calc 1
execute unless score #blocked weapons.calc matches 1 anchored eyes positioned ^ ^ ^23 positioned ~-1 ~-1.5 ~-1 run tag @a[dx=1, dy=1, dz=1, tag=!weapons.self, gamemode=!spectator] add weapons.ally
execute unless score #blocked weapons.calc matches 1 anchored eyes positioned ^ ^ ^23 positioned ~-1 ~-1.5 ~-1 run tag @e[dx=1, dy=1, dz=1, tag=weapons.companion] add weapons.ally
execute anchored eyes positioned ^ ^ ^24 unless predicate weapons:free run scoreboard players set #blocked weapons.calc 1
execute unless score #blocked weapons.calc matches 1 anchored eyes positioned ^ ^ ^24 positioned ~-1 ~-1.5 ~-1 run tag @a[dx=1, dy=1, dz=1, tag=!weapons.self, gamemode=!spectator] add weapons.ally
execute unless score #blocked weapons.calc matches 1 anchored eyes positioned ^ ^ ^24 positioned ~-1 ~-1.5 ~-1 run tag @e[dx=1, dy=1, dz=1, tag=weapons.companion] add weapons.ally
execute anchored eyes positioned ^ ^ ^25 unless predicate weapons:free run scoreboard players set #blocked weapons.calc 1
execute unless score #blocked weapons.calc matches 1 anchored eyes positioned ^ ^ ^25 positioned ~-1 ~-1.5 ~-1 run tag @a[dx=1, dy=1, dz=1, tag=!weapons.self, gamemode=!spectator] add weapons.ally
execute unless score #blocked weapons.calc matches 1 anchored eyes positioned ^ ^ ^25 positioned ~-1 ~-1.5 ~-1 run tag @e[dx=1, dy=1, dz=1, tag=weapons.companion] add weapons.ally
tag @s remove weapons.self
scoreboard players set #delta weapons.calc 600
scoreboard players operation #delta weapons.calc *= @s weapons.a.gathered
scoreboard players set #n weapons.calc 60
scoreboard players operation #delta weapons.calc /= #n weapons.calc
function weapons:ability/efficiency/own/delta
scoreboard players operation #ire weapons.calc = #delta weapons.calc
function weapons:node/focus/luminary/giving
execute as @e[tag=weapons.ally] at @s run function weapons:ability/focus/divine_ire/mend
tag @e[tag=weapons.ally] remove weapons.ally
function weapons:node/focus/luminary/given
scoreboard players set @s weapons.a.gathered 0
execute anchored eyes positioned ^ ^-0.25 ^0.6 anchored feet unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/96
execute at @e[tag=weapons.struck] positioned ~ ~1 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/97
playsound minecraft:entity.warden.sonic_boom player @a ~ ~ ~ 0.6 1.6
playsound minecraft:block.beacon.deactivate player @a ~ ~ ~ 1 1.6
execute at @e[tag=weapons.struck, sort=nearest, limit=1] run function weapons:impact/hit/18
