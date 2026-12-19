data modify storage weapons:tmp instance set value {id: "test_gladius__arcanum", enchantments: [{}, {}, {}, {}, {}], stats: [{}, {}, {}, {}, {}, {}], speed_tier: 4, damage: {earth: {min: 70, max: 90}, water: {min: 70, max: 90}}}
function weapons:instance/new_uid
function weapons:test_gladius__arcanum/compute
function weapons:test_gladius__arcanum/texts
loot give @s loot weapons:test_gladius__arcanum
