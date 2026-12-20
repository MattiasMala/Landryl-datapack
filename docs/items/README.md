# Items: tiers, slots, weapons and armour

## Tiers

**Decided.** Six tiers:

| Tier | Name | Colour | Substat slots | Tooltip style used |
|---|---|---|---|---|
| 1 | Cinis | grey | 3 | normal (white) |
| 2 | Viridis | green | 4 | set (green text, normal background) |
| 3 | Aether | aqua | 5 | legendary |
| 4 | Arcanum | purple | 6 | mythic |
| 5 | Solis | yellow | 7 | unique |
| 6 | Apex | red | fixed | fabled |

| Rule | Status |
|---|---|
| The number of substat slots depends on the tier, for weapons and armour alike. | **Decided** |
| A build can hold **one** Apex piece, a weapon or an armour piece; a second one is ignored entirely. | **Decided**, *Implemented* |
| Apex has **fixed** stats and substats, no roll: a drop that is already rare does not need farming again for good rolls. | **Decided** |
| Apex pieces carry unique passives: Stealing, Reflection, Exploding moved here (or to the skill tree). | **Decided** |
| Apex pieces as build-defining anchors (e.g. huge raw damage for multi-hit, or a big Critical Rate or Light boost). | **Proposed** |

**Decided.** The six tiers **replace** the rarities entirely: name colour, frame and tooltip
background. No rarity beside the tier.

**Decided**, *Implemented*:

- each tier uses the rarity style of the tooltip GUI with the same colour (last column); the
  pink one (rare) goes unused;
- Viridis keeps the normal background, with green name, banner and enchantment frames (it can be
  tinted green later);
- the emblem frame follows the tier, one of its 6 levels per tier;
- a definition says `tier="solis"`; the substat slots come from the tier;
- an Apex definition gives each substat one value, `("Fire Damage", "+30%")`; a new copy has them
  all, and the substat commands refuse to change them.

## Pieces of a build

**Decided.** One weapon and four armour pieces: five pieces, the base of the per-piece split
of the element effects. Armour has the same tiers and substat rules as weapons, an element, Health
and a block of three skill points. Full design: [armour](../armour/README.md). *Implemented*.

## Weapon categories

**Decided.** The many weapon models (fists, claws, daggers, short swords, longswords, katanas,
greatswords, axes, hammers, spears, scythes, bows, staffs, grimoires...) are grouped in six
categories. Each category will have its own mastery and skill tree (see
[progression](../progression/README.md#weapon-mastery)); inside a category the models differ by
look, attack speed and element. *Implemented*: `category=` in the definition (banner, emblem
icon, reference speed, base damage).

| Category | Models | Allowed attack speeds | Reference speed | Identity |
|---|---|---|---|---|
| Acies | fists, claws, daggers, short swords | Very Fast - Super Fast | Super Fast | low damage per hit, many hits: best with raw |
| Gladius | longswords, katanas, sabres, rapiers | Normal - Fast | Fast | balanced, raw or crit |
| Gravis | greatswords, axes, hammers, maces | Super Slow - Slow | Very Slow | huge slow hits: best with crit |
| Hasta | spears, halberds, scythes, tridents | Slow - Normal | Normal | reach and control |
| Telum | bows, crossbows, throwing weapons | Slow - Fast | Normal | physical projectiles, a little under melee for the range |
| Focus | staffs, wands, grimoires, relics | Normal - Fast | Normal | magic projectiles, mana and spells |

### Base damage

**Decided**, *Implemented*: base damage per hit at the reference speed, Cinis (T1) and Solis
(T5); Viridis, Aether and Arcanum in between, linear. About 50 DPS at Cinis, about 500 at Solis.

| Category | Cinis | Solis | DPS Cinis / Solis |
|---|---|---|---|
| Acies | 10-14 | 100-130 | 48 / 460 |
| Gladius | 18-24 | 180-230 | 52 / 512 |
| Gravis | 55-75 | 550-750 | 54 / 541 |
| Hasta | 22-30 | 220-300 | 52 / 520 |
| Telum | 20-28 | 200-280 | 48 / 480 |
| Focus | 22-30 | 220-300 | 52 / 520 |

- **Decided**, *Implemented*: the build rejects a weapon whose speed is outside its category's
  allowed speeds (to tune later).
- A weapon with another attack speed keeps the DPS: its damage × its ticks between attacks / the
  reference ticks (a Gravis axe at Slow: 298-406 at Solis).
- A definition can give only the elements, `damage="fire"`: the damage comes from this table,
  split evenly between the elements. Explicit ranges, `damage={"fire": "300-375"}`, still work.
- Apex (T6) weapons have fixed stats chosen one by one: they give their damage.

## Weapons today

*Implemented*, see [datapack](../datapack/README.md):

- **Attack:** see [combat](../combat/README.md#attacks).
- **Base damage and attack speed** per copy (the admin panel can change them).
- **Slots:** 5 enchantment slots and the tier's substat slots, rolled when the substat is
  placed (Apex: fixed). Any substat of the catalog can be placed: the definition gives the
  ranges of those it names, the others take their starting ranges
  ([sub-effects](../sub-effects/README.md#ranges)).

## Rules of every item

**Decided**, *Implemented*, weapons and armour:

- **Unbreakable.**
- **Off hand:** an item there gives nothing (no substats, element or piece); the off hand stays
  free for a shield or tools.
- **No required level**, on any tier, Apex included.
- **No upgrades** (+N): they were never part of the balance.
- **Later:** reach for Hasta (vanilla `entity_interaction_range`, about +0.75 to +1 block).

## Resource pack licence

New Default+ (the weapon models used so far) is **All Rights Reserved**: personal changes are
allowed, but the pack and single assets can't be redistributed, not even with credits. A public
map must not contain its textures or models: link the CurseForge page as a required download,
or ask SeaOfPixels for permission. Today `tools/build_resource_pack.py` copies New Default+ into
`Landryl Weapons Resources`, so that pack is for private use only.

The tooltip GUI is not ours either: the fonts of the tooltips, their frames, banners and
sprites, and the rarity styles are third-party art, kept outside the project in
`resourcepacks/Tooltip GUI (source)` and copied into `Landryl Weapons Resources` by the same
script. A few glyphs of ours are drawn from it (the letters of the requirement labels, the
frame of an emblem). A public map must not contain it: it has to be drawn anew first.
