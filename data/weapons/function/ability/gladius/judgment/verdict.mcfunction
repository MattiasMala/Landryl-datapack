scoreboard players operation #by weapons.calc = @s weapons.a.judged.by
scoreboard players operation #heal weapons.calc = #dealt weapons.calc
scoreboard players set #t weapons.calc 30
scoreboard players operation #heal weapons.calc *= #t weapons.calc
scoreboard players operation #heal weapons.calc /= #thousand weapons.calc
execute if score #heal weapons.calc matches 1.. as @a[tag=weapons.owner, limit=1] if score @s weapons.pid = #by weapons.calc at @s run function weapons:ability/gladius/judgment/mend
