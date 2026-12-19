execute as @a at @s run function weapons:node/acies/lurker/near
execute as @e[tag=weapons.lurked_now, tag=!weapons.lurked] run function weapons:node/acies/lurker/dulled
execute as @e[tag=weapons.lurked, tag=!weapons.lurked_now] run function weapons:node/acies/lurker/sharpened
tag @e[tag=weapons.lurked_now] remove weapons.lurked_now
