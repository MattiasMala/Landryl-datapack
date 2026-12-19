data modify storage weapons:tmp instance set value {id: "test_hasta__cinis", enchantments: [{}, {}, {}, {}, {}], stats: [{}, {}, {}], speed_tier: 3, damage: {darkness: {min: 22, max: 30}}}
function weapons:instance/new_uid
function weapons:test_hasta__cinis/compute
function weapons:test_hasta__cinis/texts
loot give @s loot weapons:test_hasta__cinis
