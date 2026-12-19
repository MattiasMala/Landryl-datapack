data modify storage weapons:tmp instance set value {id: "test_hasta__arcanum", enchantments: [{}, {}, {}, {}, {}], stats: [{}, {}, {}, {}, {}, {}], speed_tier: 3, damage: {darkness: {min: 171, max: 233}}}
function weapons:instance/new_uid
function weapons:test_hasta__arcanum/compute
function weapons:test_hasta__arcanum/texts
loot give @s loot weapons:test_hasta__arcanum
