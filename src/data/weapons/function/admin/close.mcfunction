# /function weapons:admin/close: the panel is no longer printed after each change.
tag @s remove weapons.admin
tellraw @s {text: "Admin panel closed (/function weapons:admin to open it again).", color: "gray"}
