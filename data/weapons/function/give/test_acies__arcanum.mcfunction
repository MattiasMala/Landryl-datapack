data modify storage weapons:tmp instance set value {id: "test_acies__arcanum", enchantments: [{}, {}, {}, {}, {}], stats: [{}, {}, {}, {}, {}, {}], speed_tier: 6, damage: {air: {min: 78, max: 101}}}
function weapons:instance/new_uid
function weapons:test_acies__arcanum/compute
function weapons:test_acies__arcanum/texts
loot give @s loot weapons:test_acies__arcanum
