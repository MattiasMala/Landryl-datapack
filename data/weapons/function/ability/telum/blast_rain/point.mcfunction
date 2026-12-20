tag @s add weapons.rain_point
function weapons:terrain/ground
execute at @s positioned ~ ~24.0 ~ if predicate weapons:free run function weapons:ability/telum/blast_rain/from_sky
execute at @s summon minecraft:marker run function weapons:ability/telum/blast_rain/sky
