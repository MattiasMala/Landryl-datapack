data modify storage weapons:tmp instance set value {id: "test_telum__cinis", enchantments: [{}, {}, {}, {}, {}], stats: [{}, {}, {}], speed_tier: 3, damage: {light: {min: 20, max: 28}}}
function weapons:instance/new_uid
function weapons:test_telum__cinis/compute
function weapons:test_telum__cinis/texts
loot give @s loot weapons:test_telum__cinis
