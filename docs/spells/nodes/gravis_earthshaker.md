# Earthshaker nodes (Gravis)

The slams of the Gravis tree are its blows that strike the ground: the slam of Leap Slam,
Fissure, each slam of the Ancestral Totem, the eruption of Cataclysm, Thunderclap, and the
attacks of Ground Pound and Overhead Smash. Each of them tells one common point
(`weapons:node/gravis/slam`, module `weapons:nodes/gravis_earthshaker`) where it struck and
how far it reached: a line (Fissure, Overhead Smash) is told as a circle at its middle, half
its length as the radius. Aftershock, Rubble, Totemic Link and Tectonic Shift all hang on
that point; all of this reading is **Proposed**. A node acts only while a Gravis weapon is in
the hand. The numbers below that are not in a text are constants at the top of the module,
to tune.

| Node | Kind | In game | Seen |
|---|---|---|---|
| Aftershock | effect | Where a slam lands, a marker waits `AFTERSHOCK_DELAY` (20 ticks, "a second") and then hits the slam's whole area again for 50% of the weapon's hit (`AFTERSHOCK_FACTOR` 500, from the text). | The ground cracks and a ring spreads where the slam landed, with the weight of a light blow. |
| Rubble | effect | Each slam leaves one rock (a thing, `ROCK_LIFE` 120 ticks = the text's 6 s) where it landed, `ROCK_MOST` (6) standing at once. An enemy hurt by a hit of the player that carries Knockback, with a rock of theirs within `ROCK_CRASH` (2) blocks, crashes into it on the next tick for 100% damage (`ROCK_FACTOR` 1000, from the text). A swing (a melee attack) shatters the player's rocks within `SHATTER_NEAR` (3.5) blocks: shards hit everything within `SHARD_REACH` (3) blocks of the rock for `SHARD_FACTOR` (500). | The rock is the `meteor` model shown small (`ROCK_SCALE` 0.4) in the earth palette; a puff when it stands up or crumbles, a burst and a light blow on a crash or a shatter. |
| Totemic Link | effect | Each slam also erupts around every standing totem of the player: the slam's own factor and radius, as one hit around the totem. The totem's own slams do not echo on themselves. | A ring and a crack of earth at the totem, with the weight of a light blow. |
| Tectonic Shift | keystone | Every slam is taken before its blow: a marker waits at the place for `TECTONIC_DELAY` (10 ticks, the text's "half a second") and then the whole blow, with its effects, lands there. Its area tags enemies on a radius half larger ("an area 50% larger" read as the radius times 1.5); Fissure and Overhead Smash grow half longer instead (`line_15`, `line_6`). | The ground stays cracked at the place while the blow waits. |
| Conductive | effect | The lightning is Thunderclap. When an enemy it hit stands in water (the block at its feet), the clap also hits every enemy standing in water within `CONDUCT_REACH` (12) blocks for the clap's 180%. In the rain under the open sky (`weapons:node/raining`), the lightning jumps a second time: one more jump of up to 4 blocks from each enemy the first jump reached. | A bolt stands on each enemy the water carries the hit to, a spark on each second jump. |

To confirm:
- "An area 50% larger" is built as the radius (or the length of a line) times 1.5, as a
  player sees it, not the area times 1.5 (radius × √1.5).
- "The same water" has no shape in the game: it is read as standing in water within
  `CONDUCT_REACH` blocks of the clap, whether or not the pools touch.
- "Pushed into them" is read as: hurt by a hit of the player that carries Knockback
  (the weapon's Knockback or Punch, or a push a blow adds) while a rock stands within
  `ROCK_CRASH` blocks; the rock survives the crash.
- A swing shatters rocks within `SHATTER_NEAR` blocks of the player, not only the ones
  inside the swing's arc.
- The slam of a delayed (Tectonic Shift) blow keeps the backhand of Backswing on time:
  only the slam itself lands late.

Not made: nothing of this style waits on mana; all five nodes are in the game.
