data modify storage weapons:tmp instance set value {id: "test_acies__cinis", enchantments: [{}, {}, {}, {}, {}], stats: [{}, {}, {}], speed_tier: 6, damage: {air: {min: 10, max: 14}}}
function weapons:instance/new_uid
function weapons:test_acies__cinis/compute
function weapons:test_acies__cinis/texts
loot give @s loot weapons:test_acies__cinis
