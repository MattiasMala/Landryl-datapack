# As a player holding a weapon of this pack (weapons:tmp instance; macro: its id): a copy made
# before the weapon got its item model, the enchantment of the pushes (weapons:motion,
# weapons:ability/launch) or the left click of the first ability (minecraft:piercing_weapon,
# weapons:ability/key/left), takes the static components of the weapon again (item modifier
# weapons:<id>/style).
$execute unless items entity @s weapon.mainhand *[minecraft:item_model="weapons:$(id)", minecraft:enchantments~[{enchantments: "weapons:motion"}], minecraft:piercing_weapon] run item modify entity @s weapon.mainhand weapons:$(id)/style
