# Acies - Outlaw: sub effects, keystone and passives

What the non-ability nodes of the Outlaw style do in game, as built
(src/data/weapons/module/nodes/acies_outlaw.bolt; the texts: definitions/tree_acies.bolt).
Everything chosen here is **Proposed**; the numbers that are not in a text are constants at
the top of the module, to tune.

| Node | Kind | In game | Seen |
|---|---|---|---|
| Scavenger | effect | An enemy killed while an Acies weapon is in the hand leaves a blade where it died, for 8 s (`SCAVENGER_TICKS`). Walking within 1.2 blocks of it (`SCAVENGER_PICKUP`) picks it up: the next ability cast is free, whichever its one price is: a cooldown starts already over, a mana cost is 0 (hook `mana`). One pickup frees one ability; picking a second blade first does not stack. | A gold knife sprite standing where the enemy died, glinting; a gold spark and a pickup sound when taken, and again when the free ability starts. |
| Return to Sender | effect | While the parry of Riposte is up, every projectile of the game (`#minecraft:impact_projectiles`) within 6 blocks (`RETURN_REACH`), in the player's front half and not shot by a player, is sent back once: its motion is turned around and its owner becomes the parrying player, so it hurts who shot it where the game allows an owner. | A gold spark on each projectile turned, with a shield sound. |
| Footwork | passive, 2 levels | +5% damage per level (`FOOTWORK_PER_LEVEL`) on every hit rolled while the player is moving. "Moving" is standing on a different spot (x or z, to the centimetre) than one tick earlier. | Nothing of its own: the damage numbers rise. |
| Back to the Wall | effect | With a solid block one block behind the player (at the feet or at the head), every hit deals 20% more (`WALL_MORE`) and the player gets knockback resistance 1 (an attribute modifier), so nothing pushes them. Both end the moment the wall is gone or the weapon is put away. | A brief gold shield flash at the player's back when the wall takes hold. |
| Ricochet | effect | A knife of Fan of Knives that would stop in a wall, a floor or a ceiling turns its flight around the face it came through, once per knife, and flies on with everything it carries (damage, remaining range). The face is found from the knife's direction; the mirrored angle is exact. | A small gold spark and a metallic tick at the bounce. |
| Lucky Coin | passive, 2 levels | When an ability starts, 5% chance per level (`LUCKY_PER_LEVEL`) that it cost nothing (hook `begun`): a cooldown is set back to 0 right after it started, the mana an ability spent comes back (its recast guard stays). Ultimates are not touched: they spend super, not a cooldown or mana. | A chime and a gold spark over the player when the coin lands well. |
| Gambler's Luck | keystone | Every hit of the player (attacks, abilities, thrown knives) deals between 60% and 160% (`GAMBLE_LOW`..`GAMBLE_HIGH`) of its damage, each time a fresh random share. | Nothing of its own: the damage numbers swing. |

To confirm:

- Scavenger reads "free" as the one price the ability has: no cooldown, or no mana.
- Scavenger does not stack blades: two pickups before a cast still free only the next ability.
- Footwork counts any horizontal change of position, however small, and ignores purely
  vertical movement (a jump straight up is not "moving").
- Return to Sender turns projectiles in the whole front half within reach, whether or not
  they would have hit the player, and leaves the projectiles of players alone.
- Ricochet treats every Acies projectile as a thrown knife (Fan of Knives is the only one
  today); a knife that bounces once stops normally at the next block it meets.
- Gambler's Luck also sways the hits of things the player leaves in the world, as they are
  hits of the player.

Not made (waits):

- Nothing of this style waits.
