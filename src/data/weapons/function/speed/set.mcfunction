# /function weapons:speed/set {speed: "Fast"}
# Attack speed of the held weapon: Super Slow, Very Slow, Slow, Normal, Fast, Very Fast, Super Fast.
$execute unless data storage weapons:db speed_tiers."$(speed)" run return run tellraw @s {text: "Unknown speed \"$(speed)\": Super Slow, Very Slow, Slow, Normal, Fast, Very Fast or Super Fast.", color: "red"}
$execute store result storage weapons:tmp speed_args.tier int 1 run data get storage weapons:db speed_tiers."$(speed)"
function weapons:speed/tier with storage weapons:tmp speed_args
