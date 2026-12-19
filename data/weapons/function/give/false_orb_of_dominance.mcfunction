data modify storage weapons:tmp instance set value {id: "false_orb_of_dominance", enchantments: [{}, {}, {}, {}, {}], stats: [{}, {}, {}, {}, {}, {}, {}], speed_tier: 3, damage: {fire: {min: 220, max: 300}}}
function weapons:instance/new_uid
function weapons:false_orb_of_dominance/compute
function weapons:false_orb_of_dominance/texts
loot give @s loot weapons:false_orb_of_dominance
