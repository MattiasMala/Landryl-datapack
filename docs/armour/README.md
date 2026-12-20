# Armour

*Implemented* (`armour(...)` in `definitions/*.bolt`, example: `definitions/test_armour.bolt`),
not yet tested in game.

## Pieces

**Decided.** A build has five pieces, one weapon and four armour pieces (helmet, chestplate,
leggings, boots). The per-piece split of the element effects counts these five (see
[elements](../elements/README.md#split-per-piece)).

Armour uses the same things as weapons:

| Same as weapons | Where |
|---|---|
| The six tiers: Cinis 3 substats, Viridis 4, Aether 5, Arcanum 6, Solis 7; Apex fixed | [items](../items/README.md#tiers) |
| The substat catalog and roll rules: one element Damage %, one raw Damage per element, the rest repeats | [sub-effects](../sub-effects/README.md#roll-rules) |
| 5 enchantment slots; unbreakable; no upgrades and no required level | [items](../items/README.md#rules-of-every-item) |
| One Apex piece per build, weapon or armour: the second one is ignored entirely | |

**Decided.** The base item is a vanilla armour piece with **no vanilla armour points**; for now
leather, dyed in the tier colour, until custom models exist (`model=` works as on weapons).

## Health

**Decided**, *Implemented.* The base stat of a piece is **Health**, by tier (Cinis to Solis
linear) and slot: helmet and boots ×0.8, chestplate and leggings ×1.2 of the tier's average, same
total. Apex pieces give their own (`health=` in the definition).

| Tier | Helmet, boots | Chestplate, leggings | Four pieces |
|---|---|---|---|
| Cinis | 40 | 60 | 200 |
| Viridis | 180 | 270 | 900 |
| Aether | 320 | 480 | 1600 |
| Arcanum | 460 | 690 | 2300 |
| Solis | 600 | 900 | 3000 |

Health is virtual, on scoreboards (see [combat](../combat/README.md#health)):

`max health = (base of the player level + armour Health + Health substats) × (1 + 0.5% per Strength point)`

Four Cinis pieces at level 1 give about 300; four Solis pieces at the max level about 4000, and
6000-8000 with Strength and Health substats.

## Element

**Decided.** Every armour piece has an element: one to four base elements, Elemental, Darkness or
Light. Light, Darkness and Elemental are each alone, as on weapons. The definition gives the element of
a new piece; each copy keeps its own, which the admin panel can change (`weapons:element/*`).

Each piece gives one fifth of its element's full effect, **only on damage of its own type**:

| Piece | Damage dealt | Damage taken |
|---|---|---|
| Base element (wheel) | +2% on the part of a hit of that element, against the element it beats | +2% from the element that beats it, −2% from the element it beats, 0% if it has both; the piece counts once |
| Elemental | +2% on Elemental damage | +0% |
| Light | +3% on Light damage and on heals | +0% |
| Darkness | +4% on Darkness damage | +4% from every damage type, after the reductions |

The wheel, with examples: [elements](../elements/README.md#element-wheel). Elemental, Light and
Darkness are not on the wheel.

**Decided**, drop rule (for when drops exist): a Darkness or Light piece never rolls base element
substats, and Light and Darkness substats roll only on their own pieces. On base element pieces
a buff of the wrong element can roll and does nothing.

## Damage taken

**Decided**, *Implemented* (`weapons:health/hurt`):

```
damage × (1 − Defence skill) × (1 − protections) × (1 − element Defence) × (1 + wheel) × (1 + 4% per Darkness piece)
```

Three reductions that multiply (**Decided** by the designer: Protection is one part of the
formula, so the defences keep counting when it is high; the bounds **Decided** too). Each has a
bound of its own, and the three together leave at least 10% of the hit (`REDUCTION_CAP`,
`landryl/combat.py`):

| Reduction | Value | Bound |
|---|---|---|
| Defence skill points | 0.2% per point | 20% (100 points) |
| Protections: Protection | 4% per level, every hit | together at most 80% (`PROTECTION_CAP`), as the 20 points of vanilla |
| Fire Protection | 8% per level, fire and lava | (with the other protections) |
| Blast Protection | 8% per level, explosions | |
| Projectile Protection | 8% per level, projectiles | |
| Feather Falling | 12% per level, falls | |
| Element Defence substat (Earth ... Darkness Defence) | its value, against hits of that element | 80% (`ELEMENT_DEFENCE_CAP`); a negative one adds damage, up to +100% |

Example: Protection X on two pieces (80%), 50 Defence points (10%) and 30% Fire Defence
against the hit of a Fire enemy leave 0.2 × 0.9 × 0.7 = 12.6% of the hit; the same without
the Fire Defence 18%.

- An enemy hit has the element of the tag `weapons.element.<element>` of the attacker or of its
  projectile. Environmental damage (fall, lava, drowning) is neutral. Defence, the protections
  and Darkness's penalty apply to everything.
- The other armour enchantments act as in vanilla (Thorns, Depth Strider, Respiration...): the
  enchantment slots are written on the item as real enchantments, hidden in the tooltip.

## Skill point block

**Decided.** Beside its substats, every armour piece has a block of **three different skill
points**: a primary, a secondary and a tertiary. The other two stats are 0 on that piece. The
build adds up each stat; above 100 a stat gives nothing more.

### Archetypes

The archetype is part of the definition and fixes the primary stat:

| Archetype | Primary | Passive per point | At 100 | Acts |
|---|---|---|---|---|
| Vigor | Strength | +0.5% Max Health | +50% | yes |
| Fluxus | Dexterity | −0.3% Spell Cooldown | −30% | yes |
| Mens | Intelligence | +0.5% Mana Regen | +50% | yes |
| Aegis | Defence | −0.2% damage taken | −20% | yes |
| Celer | Agility | +0.3% Walk Speed (the only source in the game) | +30% | yes |

### Values

| Stat | Chosen by | Value |
|---|---|---|
| Primary | the archetype | fixed by tier |
| Secondary | the player, among the stats left (not the primary, not the tertiary); it can be changed later (for now in the admin panel, later at a bench or NPC) | fixed by tier |
| Tertiary | random when the piece is given, among the four stats that are not the primary | rolled in a range fixed by tier |

| Tier | Primary | Secondary | Tertiary |
|---|---|---|---|
| Cinis | 11 | 8 | 4-6 |
| Viridis | 15 | 11 | 6-8 |
| Aether | 20 | 14 | 7-11 |
| Arcanum | 24 | 17 | 9-13 |
| Solis | 28 | 20 | 10-15 |
| Apex | three different stats, fixed by the definition, about 70 points in total | | |

Solis gives 58-63 points per piece, about 240 over four pieces: at most two stats reach 100.

### Passives and substats

**Decided.** A passive adds to the substats of the same kind (Max Health, Spell Cooldown, Mana
Regen) in one pool, and the global caps apply to the sum (Spell Cooldown −70%).

## Open

- Custom models for the armour pieces.
