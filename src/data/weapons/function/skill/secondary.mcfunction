# /function weapons:skill/secondary {stat: "dexterity"}: the secondary skill point stat of the
# held armour piece: not its archetype's (primary), not the tertiary. It can be changed any time.
from landryl.identifications import SKILLS

execute unless function weapons:instance/from_hand run return run tellraw @s {text: "Hold an armour piece of this pack.", color: "red"}
execute unless data storage weapons:tmp model{kind: "armour"} run return run tellraw @s {text: "Hold an armour piece of this pack.", color: "red"}
execute if data storage weapons:tmp model{fixed: 1b} run return run tellraw @s {text: "Apex skill points are fixed.", color: "red"}
$data modify storage weapons:tmp args set value {stat: "$(stat)", known: 0b}
for skill_name in SKILLS:
    SKILL_FILTER = f'args{{stat:"{skill_name}"}}'
    execute if data storage weapons:tmp SKILL_FILTER run data modify storage weapons:tmp args.known set value 1b
execute if data storage weapons:tmp args{known: 0b} run return run tellraw @s {text: "Skill points: strength, dexterity, intelligence, defence or agility.", color: "red"}
$execute if data storage weapons:tmp model.skills{primary: "$(stat)"} run return run tellraw @s {text: "$(stat) is already the primary (the archetype's).", color: "red"}
$execute if data storage weapons:tmp instance.skills{tertiary: "$(stat)"} run return run tellraw @s {text: "$(stat) is already the tertiary.", color: "red"}
$data modify storage weapons:tmp instance.skills.secondary set value "$(stat)"
function weapons:instance/to_hand
$tellraw @s {text: "Secondary skill: $(stat)", color: "green"}
