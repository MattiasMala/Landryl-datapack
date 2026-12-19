execute if score @s weapons.channel_tap matches 5.. run return run function weapons:ability/channel/end/4
execute if score @s weapons.channel_held matches 1 if score @s weapons.channel_gap matches 5.. run return run function weapons:ability/channel/end/4
execute if score @s weapons.channel_key matches 4 unless predicate weapons:sneaking run return run function weapons:ability/channel/end/4
execute if score @s weapons.channel_t matches 60.. run return run function weapons:ability/channel/end/4
function weapons:ability/focus/divine_ire/each
