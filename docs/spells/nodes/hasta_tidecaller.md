# Hasta / Tidecaller: sub effects, keystone and passives

What the nodes of the Tidecaller style that are neither abilities, ultimates nor moveset
changes do in game, exactly as built (`src/data/weapons/module/nodes/hasta_tidecaller.bolt`;
checks: `tools/nodes/hasta_tidecaller.py`). Every node acts only while a Hasta weapon is in
the hand. All of it is **Proposed**.

| Node | Kind | In game | Seen |
|---|---|---|---|
| Soaked | effect | The wave of Tidal Wave leaves a puddle every `PUDDLE_EVERY` ticks (3, to tune: one every 3 blocks of its way), and the whirlpool leaves one under itself; each puddle stays 8 s (the text, `PUDDLE_TICKS`), longer with Spell Duration. An enemy standing in water - a water block at its feet, or within `PUDDLE_REACH` (1.2, to tune) of any Tidecaller's puddle - takes 30% more (the text, `SOAKED_MORE`) from every hit of Storm Lance (the bolt and its jumps). A bolt that hits such an enemy also passes on to every other enemy standing in water within `CONDUCT_REACH` (6, to tune) on the next tick, for the same factor; a passed-on bolt is boosted by water too but does not pass on again. | A small sheet of water on the ground for each puddle; splashes on a boosted enemy; a spark and splashes where the bolt passes on. |
| Undertow | effect | When the wave of Tidal Wave is stopped (a wall higher than a step of 2 blocks, a drop deeper than 3) it turns around once and rolls back as far as it came. The enemies this wave had hit can be hit again (250% a second time) as it rolls over them on the way back, and are then carried with it, towards the player. | A ring of water at the wall, the blow of a wave, and the wave itself rolling back. |
| Quench | effect | Every tick the wave (5 points across its width) and the whirlpool (5 points of its circle) put out the fire blocks at those points, set the `Fire` of the enemies within `QUENCH_WAVE` / `QUENCH_POOL` blocks (5 / 2.5, to tune) to 0, and turn the lava at or under those points to stone. The lava comes back after 10 s (the text, `QUENCH_TICKS`), or at once when the player who turned it leaves the game; a block something else filled meanwhile is left as it is. | A puff of cloud and the extinguish sound where lava turns. |
| Maelstrom | keystone | Everything of the player's that pushes pulls instead: (1) the wave of Tidal Wave no longer carries the enemies it reached along - each tick it drags them `MAEL_PULL` thousandths (60, to tune) of the way towards the player; (2) a hit of the player whose Knockback (the enchantment, or an ability's added push) would push an enemy away throws it to the player instead (the pack's usual pull). The whirlpool already pulls and is unchanged. | Splashes on the dragged enemies. |
| Rainmaker | effect | While it rains on the player (raining and open sky above: the rain half of the test Riptide uses), and an ability of this style (Riptide, Whirlpool, Storm Lance, Tidal Wave) is the one at work, 30 is added to `weapons.range_more` each tick (`RAIN_MORE`, the text's 30%): the abilities aim, reach around and fly 30% farther. "At work" = `weapons.casting` holds one of the four; a `begun` hook gives the bonus at the very start of a style cast too, guarded (`rainmaker_given`) so it is never given twice in a tick. And under the same rain Whirlpool and Storm Lance cost half the mana (the hook `mana`; Riptide costs none, Tidal Wave is an ultimate). | Nothing of its own: the abilities themselves land and reach farther, and cost less. |

To confirm

- Soaked: "your lightning" is read as Storm Lance (the style's only lightning); "pass it on
  to each other" is read as one jump through the water per bolt, at the hit's own factor,
  never chaining further (else two enemies would pass it back and forth without end).
- Undertow: the second hit lands when the returning wave reaches each enemy again, not at
  the instant it meets the wall; "dragged back towards you" is the normal carry of the wave,
  now rolling towards the player.
- Maelstrom: in this style nothing else pushes (the wave's crash and the whirlpool push
  nothing); the keystone therefore changes the wave's carry and the Knockback of hits.
- Rainmaker: the bonus holds on every tick an ability of the style was the last one started,
  also after its effect ended, until another ability starts; this is the simplest reading of
  "while an ability of this style is at work" the pack's scores allow.
- Quench: the stone is placed by a plain marker, not a thing, so that it can outlive the wave
  and still be put back when its owner leaves; Spell Duration does not stretch its 10 s.

Not made

- Nothing of this style waits. Flow (a plain bonus to Mana Regen) and Sea Legs (a plain
  bonus to Spell Efficiency) are read centrally.
