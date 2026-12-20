# Gladius, Vanguard: sub effects and keystone

What the nodes of the Vanguard style that are neither abilities, ultimates, movesets nor
plain bonuses do in game, as built (src/data/weapons/module/nodes/gladius_vanguard.bolt,
checks in tools/nodes/gladius_vanguard.py). All of it is **Proposed**; the numbers the texts
give come from the texts, the others are constants at the top of the module, to tune.

| Node | Kind | In game | Seen |
|---|---|---|---|
| Collision | effect | An enemy struck by a sweep that pushes (Knockback on the weapon, or Sweeping Edge) is watched for `COLLISION_TICKS` (8) ticks. If a non-passable block stands right behind it (one block away from the pusher, at knee height), or another enemy is within 1 block of it, it takes 60% of a hit of the weapon, and so does the enemy it ran into. One crash per sweep: the watch ends with it. | A fire burst on the crashed enemy and the thump of a light blow. |
| Earthsplitter | effect | When Mortal Strike lands, the ground also cracks in a line 6 blocks long ahead of the player: every enemy on the line takes 80% of a hit of the weapon, and the line becomes a trench of broken ground (`impact`, trench 6), which heals like any broken ground. | The trench itself, a fire crack on the ground along the line, and the dust and sound of a heavy blow. |
| Cut the Line | effect | After every melee attack of the weapon, the projectiles of the game (`#minecraft:impact_projectiles`: arrows, tridents, fireballs...) within `CUT_REACH` (2) blocks of a point `CUT_AHEAD` (1.5) blocks ahead of the eyes are removed, unless a player shot them. | A small fire spark where each projectile is cut, and the sound of something breaking. |
| Vortex | effect | When Bladestorm or Sweeping Edge starts (the `begun` hook, before their first hit), every enemy within 7 blocks is thrown towards the player (`pull()`: about all the way there, with a small lift). | A wide fire ring on the ground around the player and a riptide sound. |
| Unstoppable Force | keystone | Every hit the player rolls while holding a Gladius weapon: a critical roll is taken back (the damage divided by the player's critical factor, the critical flag cleared), the damage is then raised by 20%, and the knockback levels of the hit are doubled. A hit that a mark would make critical later (Rising Cut's juggle) is taken back the same way. | Nothing of its own: the grey critical cross never shows, the push is visibly longer. |

To confirm (the readings that leave the most room):

- **Collision**: "your sweeps push" is read as any melee hit of a Gladius attack whose hit
  carries knockback, plus Sweeping Edge; a sweep with no push starts no watch. "Into a wall
  or into another enemy" is read as nearness during the watched ticks: a wall one block
  behind the push, or an enemy within 1 block; the push itself is not followed block by
  block. Two enemies pushed into each other each crash once, so each takes the sweep plus
  two 60% hits.
- **Earthsplitter**: the line starts on the ground under the player and runs along the view
  on the ground, up a step of 2 blocks and down a drop of 3 at most, as every line on the
  ground does ([Blocks and ground](../README.md#casting-an-ability)); enemies in the sweep and
  on the line take both hits.
- **Cut the Line**: "in the air" is read as in front of the player when the sweep lands, not
  as along the whole arc of the swing; the pack's own projectiles (markers and displays) are
  not of the game's projectile type and are never cut.
- **Unstoppable Force**: "20% more" multiplies the damage of the hit after the critical is
  taken back; the element-wheel parts of the hit are left as rolled. "Push twice as far"
  doubles the knockback levels the hit carries: a hit that pushes nothing still pushes
  nothing.

Not made: nothing of this style waits. Second Wind (a plain bonus to Life Steal) is read
centrally.
