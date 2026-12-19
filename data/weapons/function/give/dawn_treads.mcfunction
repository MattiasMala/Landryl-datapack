data modify storage weapons:tmp instance set value {id: "dawn_treads", enchantments: [{}, {}, {}, {}, {}], stats: [{key: "light_damage", roll: 40}, {key: "light_defence", roll: 20}, {key: "healing_efficiency", roll: 20}], skills: {}, element: {light: true}}
function weapons:instance/new_uid
function weapons:dawn_treads/compute
function weapons:dawn_treads/texts
loot give @s loot weapons:dawn_treads
