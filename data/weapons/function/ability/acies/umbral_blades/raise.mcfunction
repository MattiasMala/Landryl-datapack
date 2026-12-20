scoreboard players set #t.life weapons.calc 120
function weapons:ability/duration/life
scoreboard players set #n weapons.calc 10
scoreboard players operation #t.life weapons.calc /= #n weapons.calc
execute if score #t.life weapons.calc matches ..0 run scoreboard players set #t.life weapons.calc 1
scoreboard players operation #t.life weapons.calc *= #n weapons.calc
scoreboard players operation @s weapons.a.umbral = #t.life weapons.calc
function weapons:ability/acies/umbral_blades/over
scoreboard players operation #vfx.owner weapons.calc = @s weapons.pid
execute unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/19
playsound minecraft:item.trident.riptide_1 player @a ~ ~ ~ 0.5 1.7
function weapons:impact/hit/7
