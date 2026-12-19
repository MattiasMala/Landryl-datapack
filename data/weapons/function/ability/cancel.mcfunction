function weapons:ability/reset
scoreboard players set @s weapons.a.riposte 0
scoreboard players set @s weapons.a.shadowstep 0
scoreboard players set @s weapons.a.double 0
scoreboard players set @s weapons.a.umbral 0
scoreboard players set @s weapons.a.spree 0
scoreboard players set @s weapons.a.death_from_above_safe 0
scoreboard players set @s weapons.a.one_by_one 0
scoreboard players set @s weapons.a.surge 0
scoreboard players set @s weapons.a.hallowed 0
scoreboard players set @s weapons.a.redash 0
scoreboard players set @s weapons.a.wrath 0
scoreboard players set @s weapons.a.cuts 0
scoreboard players set @s weapons.a.wall_kick_sweep 0
scoreboard players set @s weapons.a.momentum 0
scoreboard players set @s weapons.a.challenge 0
scoreboard players set @s weapons.a.berserk 0
scoreboard players set @s weapons.a.unbreakable 0
scoreboard players set @s weapons.a.vaulting 0
execute if score @s weapons.a.back_to_the_wall_on matches 1.. run function weapons:node/acies/back_to_the_wall/cancel
function weapons:ability/gravis/intimidating_cry/lost
function weapons:ability/gravis/brace/drop
function weapons:ability/gravis/challenge/drop
function weapons:ability/gravis/unbreakable/lost
function weapons:ability/hasta/reap/lost
