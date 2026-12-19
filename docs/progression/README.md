# Progression: levels, drops, mastery

## Player level

| Idea | Status |
|---|---|
| The player level needs a use besides drops. | **Decided** as a goal |
| Base HP grows with the level: 100 at level 1, 1000 at the max level, linear. | **Decided**, *Implemented* |
| Base mana grows with the level: 100 at level 1, 200 at the max level, linear. | **Decided**, *Implemented* ([spells](../spells/README.md#mana)) |
| Max level | **Open**; 100 for now |
| How the level rises | **Open**; for now `/function weapons:player/level {level: 50}` |
| Some content unlocks at a level: the Tier 6 slot, Darkness to Light purification, endgame dungeons. | **Proposed** |
| The class is not chosen: it comes from the build (what you equip, how you spend skill tree points). | **Decided** |

## Drop tiers

Tiers: 1 Cinis, 2 Viridis, 3 Aether, 4 Arcanum, 5 Solis, 6 Apex (see [items](../items/README.md#tiers)).

Designer's idea (**Leaning**):

- The chance of each tier comes from the **player level plus the dungeon difficulty**.
- Example: an endgame dungeon adds +50% to Tier 5, and max level adds another +50%, so you always
  get Tier 5.

**Proposed** fix for farming easy content at max level:

- The **dungeon sets which tiers can drop** (the ceiling), and the level only shifts the chances
  between those tiers:

| Dungeon | Tiers | Under-levelled | Max level |
|---|---|---|---|
| Early | 1-2 | mostly Tier 1 | 100% Tier 2, never Tier 5 |
| Mid | 2-4 | mostly Tier 3 | 100% Tier 4 |
| Endgame | 4-5, plus Tier 6 | e.g. 60% Tier 5, 40% Tier 4 | 100% Tier 5, plus a separate small chance (2-5%) of the boss's Tier 6 |

- **Proposed.** Do not tie drop tiers to weapon mastery: switching from bow to sword at endgame
  would drop you back to Tier 1.
- **Decided**, *Implemented*: no required level on items, on any tier. The level only drives
  drop chances (and base health).
- **Open.** Where Darkness materials and Light purification come from: specific endgame
  dungeons or bosses, or rare drops from high-tier dungeons.

## Weapon mastery

| Idea | Status |
|---|---|
| Each weapon category (Acies, Gladius, Gravis, Hasta, Telum, Focus: see [items](../items/README.md#weapon-categories)) has its own level that rises as you use it, up to a cap. | **Leaning**; the level exists, it does not rise yet |
| Mastery levels give points for that weapon's skill tree (see [spells](../spells/README.md#skill-trees)). | **Leaning**, *Implemented* |
| 100 skill points for each tree at most, not shared: the points of a category are spent only in its own tree. | **Decided**, *Implemented* |
| The 100 points are 100 mastery levels, 1 skill point each. | **Proposed**; these values for now |
| How the mastery level rises | **Open**; for now `/function weapons:mastery/set {category: "acies", level: 10}` (`"all"` for every category) |

The resulting split is **Proposed**:

- **Player level:** global progress: base stats, drop chances, access to the endgame.
- **Weapon mastery:** specialisation: spells and skill tree nodes.

*Partly implemented:* the mastery level of each category (0 to 100) and its skill points.
Nothing raises the level yet.
