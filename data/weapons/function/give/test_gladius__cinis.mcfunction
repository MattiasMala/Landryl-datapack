data modify storage weapons:tmp instance set value {id: "test_gladius__cinis", enchantments: [{}, {}, {}, {}, {}], stats: [{}, {}, {}], speed_tier: 4, damage: {earth: {min: 9, max: 12}, water: {min: 9, max: 12}}}
function weapons:instance/new_uid
function weapons:test_gladius__cinis/compute
function weapons:test_gladius__cinis/texts
loot give @s loot weapons:test_gladius__cinis
