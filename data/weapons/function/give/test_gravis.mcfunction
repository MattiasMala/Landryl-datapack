data modify storage weapons:tmp instance set value {id: "test_gravis", enchantments: [{}, {}, {}, {}, {}], stats: [{}, {}, {}, {}, {}, {}, {}], speed_tier: 1, damage: {thunder: {min: 550, max: 750}}}
function weapons:instance/new_uid
function weapons:test_gravis/compute
function weapons:test_gravis/texts
loot give @s loot weapons:test_gravis
