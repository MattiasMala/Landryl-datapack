execute if score @s weapons.channel_tap matches 5.. run return run function weapons:ability/channel/end/3
execute if score @s weapons.channel_held matches 1 if score @s weapons.channel_gap matches 5.. run return run function weapons:ability/channel/end/3
execute if score @s weapons.channel_key matches 4 unless predicate weapons:sneaking run return run function weapons:ability/channel/end/3
execute if score @s weapons.channel_t matches 100.. run return run function weapons:ability/channel/end/3
function weapons:ability/focus/arcane_missiles/each
