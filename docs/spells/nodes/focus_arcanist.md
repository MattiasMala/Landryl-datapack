# Focus / Arcanist: sub effects, keystone and passives

What the nodes of the Arcanist style that are neither abilities, ultimates, moveset changes
nor plain bonuses do in game (`src/data/weapons/module/nodes/focus_arcanist.bolt`; checks:
`tools/nodes/focus_arcanist.py`). Everything chosen here is **Proposed**; the numbers the
texts do not give are constants at the top of the module, to tune.

| Node | Kind | In game | Seen |
|---|---|---|---|
| Leyline | effect | Standing on the same spot for 2 s (40 ticks, `LEYLINE_WAIT`) opens a circle under the player (one at most). While they stand within `LEYLINE_RADIUS` (2.5) blocks of it, their spells reach 20% farther (20 is added to `weapons.range_more` every tick, as Spell Range reads it) and they gain 3 mana a second (`LEYLINE_MANA`, a share every tick). The circle stays while they stand in it and goes the tick they leave it. | A slow arcane circle on the ground, faint arcane dots over it; a resonate chime when it opens, a break note when it closes. |
| Mind Over Matter | keystone | With a Focus weapon in the hand, 30% (`MOM_SHARE`) of each hit the player takes is paid by mana first, while there is mana. A point of mana pays as much damage as the base health of the player's level holds for each point of its base mana (`weapons.a.mana_per_hp`, set by `weapons:player/passives`: 1 damage at level 1, 5 at level 100). When the mana cannot pay the whole share, all of it pays what it can and the rest is taken from the health. | Nothing of its own: the mana bar of the HUD drops instead of the health bar. |
| Displacement | effect | Blink cast while an enemy is on the view line within Blink's reach (10 blocks, farther with Spell Range) swaps the player's place with that enemy, instead of the teleport ahead, when a body two blocks tall could go in a straight line from the player to the enemy (`weapons:move/way`, the way of a teleport of [the shared rules](../README.md)); with no free way there is no swap, and Blink goes on as written. The image of Blink still stays at the player's old place, which the enemy now stands on. With nobody on the view, Blink works as written. | The puff of Blink at both ends of the swap, the teleport sound twice. |
| Refraction | effect | The Wand Beam: when the first block its line meets within its 20 blocks is glass, ice or water (block tag `weapons:refracting`), the enemy nearest to that point (within `REFRACTION_REACH`, 12 blocks) takes the same hit as the beam's, once per beam hit; the light goes on through glass, ice and water, so the enemy may stand behind them, never behind another block. The missiles of Arcane Missiles: one that flies into glass, ice or water turns there towards the nearest enemy (within the same reach) and seeks it, once per missile; with no enemy near, the glass stops it (water lets it fly on). | A line of arcane dots from the bounce point to the enemy the beam bends to, an arcane spark at the bounce, a chime. |
| Spell Eater | effect | The Arcane Orb swallows the projectiles of the game that no player shot (the test of Sanctuary: `on origin` is no player) that come within `EATER_REACH` (1.5) blocks of it: they are removed, and the orb grows with each one, up to `EATER_MOST` (4) times: its size on screen by `EATER_GROW` (0.4) a swallow, and its swallowing reach by `EATER_REACH_STEP` (0.3) blocks. | The black hole drawn bigger after each swallow, an arcane spark where the projectile dies, a break note and an eating sound. |

To confirm (the readings that leave the most room):

- Leyline: "standing still" is standing on the same block coordinates (hundredths) as one
  tick ago; turning the view in place still counts as standing still. The circle has no life
  of its own: it goes only when the player leaves it (or puts the weapon away). Spell
  Duration does not stretch it, since its life is not a time. The 3 mana a second of its
  text are a little more than the regen of 12 per 5 s given again, as the text's number was
  written to be.
- Displacement: the text does not say what happens to the image; the reading chosen keeps
  it, at the player's old place, so the other half of Blink's text (the enemies attack it)
  still happens where the enemy arrives.
- Refraction: "grows … its reach" of the text of Spell Eater and "towards the nearest
  enemy" here both leave room. The beam bounces as one extra hit on the nearest enemy, not
  as a drawn second beam that hits everything on its way; a missile bounces only when an
  enemy is near enough to bounce towards. Glass panes are not in `weapons:refracting` (only
  full glass blocks, tinted glass, ice and water).
- Spell Eater: "grows" is read as the orb's size on screen and the reach within which it
  swallows; the pull and the damage of the orb keep the ability's own 4 blocks.
- Mind Over Matter pays with the pool as it stands: the share a hit takes from the mana is
  worth more health at a high level (1:1 at level 1, 1:5 at level 100), as the text's "a
  point of mana" is read against the base health and base mana of the level.

Not here: Deep Well, Efficiency, Flow (plain bonuses to Max Mana, Spell Cost and Mana Regen)
and Seeker (a plain bonus to Spell Homing) are read centrally.
