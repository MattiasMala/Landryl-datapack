# Unique number of the copy: storage weapons:tmp instance.uid.
function weapons:instance/next_uid
execute store result storage weapons:tmp instance.uid int 1 run scoreboard players get #last_uid weapons.calc
