# Elements (damage types)

## Damage types

**Decided.** Eight damage types:

- **Base elements:** Earth, Thunder, Water, Fire, Air.
- **Endgame types:** Elemental, Darkness, Light.

There is no Neutral damage. *Implemented.*

## Rules

| Rule | Status |
|---|---|
| A weapon can have one to four base elements together. | **Decided**, *Implemented* |
| Elemental is never rolled. A weapon becomes Elemental when it has all five base elements: their ranges add up, min with min and max with max. | **Decided**, *Implemented* (in definitions, and in game by `damage/set`, `damage/move` and the admin panel) |
| Light, Darkness and Elemental are each alone on a weapon: never together, never with a base element. | **Decided**, *Implemented* |
| How Light and Darkness are obtained or applied (drop, material, upgrade). | **Open**, deferred by the designer |
| Making Elemental easier to obtain than Darkness and Light (it is the accessible endgame). | **Decided** as a goal; how is **Open** |

## Ranking

**Decided.** The intended power order is:

> Light > Darkness / Elemental > one to five base elements

Light is the best. Elemental is easier to build, and the designer accepts that compromise.

Roles:

| Type | Role | Damage dealt | Damage taken |
|---|---|---|---|
| Elemental | Accessible endgame, all-rounder: every element substat helps it, no weakness | x1.10 against everything | normal |
| Darkness | Glass cannon: highest damage, highest risk | x1.20, **damage only** | +20% from everything |
| Light | Purified Darkness: stable endgame, best for heal and support builds | x1.15, applies to **everything**, heals included | normal |
| Base element | Wheel: strong against one element, weak against another | x1.10 only against the element it beats | +10% from the element that beats it, −10% from the one it beats |

- **Decided.** These are **final multipliers**, applied after every other bonus, critical hits
  included. They are not added to the % bonuses.
- **Decided.** Elemental has no penalty and is not weak to Light. Elemental is not hindered in
  Light dungeons.
- **Decided.** Darkness's penalty is universal: +4% damage taken per piece (at most +20%) from
  every damage type, not only from Light. Dungeons can then have any theme; no Light-only endgame
  is needed. It multiplies with Defence's reduction (see
  [sub-effects](../sub-effects/README.md#skill-points)).

## Split per piece

**Decided.** Bonus and penalty both scale with how many pieces of that type you wear. The
weapon counts as a piece. Each piece gives one fifth of the full effect:

| Piece | Damage | Damage taken |
|---|---|---|
| Elemental | +2% | +0% |
| Light | +3% (heals too) | +0% |
| Darkness | +4% | +4% |
| Base element | +2% against the element it beats | see [the wheel](#element-wheel) |

Example: 3 Darkness pieces and 2 Light pieces give +12% Darkness damage, +6% from Light
(damage and heals), and +12% damage taken.

This closes the exploit of a Darkness weapon (full bonus) worn with Light or Elemental armour
(no penalty).

- **Proposed.** Five pieces in total: one weapon and four armour pieces. Accessories were
  mentioned but are not defined.
- **Decided.** A piece's bonus works only on damage of its own type (Light also on heals).
- *Implemented*: weapon and armour pieces, damage dealt and taken, Light on heals.

## Element wheel

**Decided.** Each element beats the next one:

```mermaid
flowchart LR
  Earth --> Water --> Fire --> Air --> Thunder --> Earth
```

Earth beats Water, Water beats Fire, Fire beats Air, Air beats Thunder, Thunder beats Earth.

**Defence**, per piece, against an incoming element:

- a piece the incoming element beats: **+2%** damage taken;
- a piece that beats the incoming element: **−2%** damage taken;
- any other piece: 0%.

Check on the designer's examples, against Water:

| Pieces | Damage taken |
|---|---|
| 5 Fire | 5 x +2% = +10% |
| 2 Fire + 3 Thunder | 2 x +2% + 3 x 0% = +4% |
| 2 Fire + 2 Earth | 2 x +2% + 2 x −2% = 0% |

**Attack**, per piece: **+2%** (at most +10%), only against the element it beats. Elemental's
x1.10 works against everything, which makes it an upgrade over the base elements.

**Decided.** Pieces and weapons with more than one base element:

- **Defence:** a piece counts **once**, at most ±2%, not once per element. It has the element
  the incoming one beats: +2%. It has the element that beats the incoming one: −2%. Both: 0%.
  So a four-element armour piece cannot multiply the wheel.
- **Attack:** the +2% per piece goes to **each damage type of the hit separately**. A Fire +
  Earth weapon against a Water enemy boosts only the Earth part (Earth beats Water), not Fire.

**Decided.** Elemental, Light and Darkness are not on the wheel: its ±2% never applies to them,
in attack or defence.

- Worn by the player: Elemental and Light take normal damage; Darkness takes +4% per piece from
  any damage type.
- Hit by an enemy's Elemental, Light or Darkness attack: the wheel of the base element armour does
  not count; only Defence, the Light/Darkness Defence substats and Darkness's penalty do.

**Decided**, *Implemented*: an enemy's element is the entity tag
`weapons.element.<earth|thunder|water|fire|air>`. Untagged enemies are neutral (no wheel bonus).
The training dummy gets one with `/function weapons:dummy/element {element: "water"}` (buttons
in `/function weapons:list`).

## Darkness to Light

- **Leaning.** Light is obtained by purifying Darkness.
- **Decided.** Purifying does not raise the stats: the piece keeps everything it has, loses
  Darkness's penalty, and goes from x1.20 (damage only) to x1.15 (everything).
- **Proposed.** When a piece is purified, its Darkness substats become the matching Light ones,
  so nothing has to be farmed again.

## Elements on armour

- **Decided.** Every armour piece has an element: one to four base elements, Elemental, Darkness
  or Light. Its effects are the per-piece ones above. Full design: [armour](../armour/README.md).
- **Decided**, drop rule: Darkness and Light pieces never roll base element substats, and Light and
  Darkness substats roll only on their own pieces. On base element pieces a buff of the wrong
  element can roll and does nothing.
- *Implemented*: see [armour](../armour/README.md).

## Buffs of each damage type

| Type | Buffed by | Status |
|---|---|---|
| Base element | Its own substats (% and raw) | **Decided** |
| Elemental | The substats of all five base elements, summed without any division. Balanced by the limit of one element % per piece (see [sub-effects](../sub-effects/README.md#roll-rules)). | **Decided** |
| Light, Darkness | Only their own substats, with rolls a little higher than the base elements | **Decided** |

A buff of the wrong type on a piece (a Darkness buff on a Fire weapon) is allowed: it simply
does nothing. That is part of the roll luck. **Decided**; *Implemented*: there is no rule
against it.

Skill points never boost damage (see [sub-effects](../sub-effects/README.md#skill-points)).
*Implemented*.
