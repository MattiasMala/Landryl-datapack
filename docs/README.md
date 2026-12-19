# Design documents

One folder per system. Each document separates what is decided from what is still open, and
says how far the data pack already does it.

| Folder | System |
|---|---|
| [elements](elements/README.md) | Damage types: the 5 base elements and their wheel, Elemental, Darkness, Light |
| [sub-effects](sub-effects/README.md) | Sub effects (substats): the target list, roll rules, ranges, caps |
| [items](items/README.md) | Tiers, substat slots, Apex, weapon categories and base damage, resource pack licence |
| [armour](armour/README.md) | Armour pieces: element, skill point block and archetypes |
| [combat](combat/README.md) | Damage formula, health, attacks and how the weapon shows them, the effects (VFX), critical hits, attack speed, potion effects |
| [progression](progression/README.md) | Player level, drop tiers, dungeons, weapon mastery |
| [spells](spells/README.md) | Spells, the skill trees, what the moveset changes, the abilities and the passives do in game |
| [datapack](datapack/README.md) | What the data pack does today: files, commands, build, checks |

Source: the balance discussion of 2026-12-10 (`conversazione.txt`), the work on the data pack
up to that day, and the designer's requests after it: the skill trees, then the attacks of the
movesets shown by the weapon, then the abilities and the VFX.

## Status tags

| Tag | Meaning |
|---|---|
| **Decided** | The designer chose it. |
| **Leaning** | The designer liked it but did not settle it. |
| **Proposed** | Suggested during the discussion, never confirmed by the designer. |
| **Open** | A question with no answer yet. |
| *Implemented* / *Not implemented* / *Conflicts* | State of the data pack against the design. |

## Not implemented yet

Decided in the design, missing from the data pack:

| Missing | Why | Document |
|---|---|---|
| Hasta reach through `entity_interaction_range` | Later | [combat](combat/README.md#attacks) |
| How the player level rises; max level | No level system yet: `weapons.player_level` is set by hand. Base health and base mana already follow it | [progression](progression/README.md#player-level) |
| Custom armour models | First version with leather pieces | [armour](armour/README.md#open) |
| Spell Efficiency on the boosts and shields of the abilities | Which boosts and shields Spell Efficiency changes is to decide ability by ability (heals, pushes and drags follow it) | [sub-effects](sub-effects/README.md#how-the-spell-and-health-sub-effects-act) |
| Light/Darkness substats rolling only on Light/Darkness pieces; raw ranges per tier | No drops yet: pools are written by hand | [sub-effects](sub-effects/README.md#ranges) |
| Drop tiers; how the mastery level rises | Not started | [progression](progression/README.md) |
