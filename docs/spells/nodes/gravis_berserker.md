# Gravis — Berserker: sub effects, keystone and passives

What the nodes of the Berserker style that are neither abilities, ultimates, moveset changes
nor plain bonuses do in game, as built (module `weapons:nodes/gravis_berserker`, checks
`tools/nodes/gravis_berserker.py`). Everything chosen here is **Proposed**; the numbers that
are not in a node's text are constants at the top of the module, to tune.

| Node | Kind | In game | Seen |
|---|---|---|---|
| Tremor | effect | The slam of Leap Slam reaches 1 block further for every 2 blocks fallen between the highest point of the leap and the landing (`TREMOR_MOST`, 6, caps the growth). The wider ring deals the slam's own 150%. | A blood-red ring on the ground as wide as the widened slam. |
| Ragdoll | effect | A melee swing that kills throws the body 6 blocks along the swing, as a thing that flies `RAGDOLL_BLOCKS`/`RAGDOLL_LIFE` = 0.75 blocks a tick. Enemies within `RAGDOLL_REACH` (1 block) of its way that it sees take 80% of the weapon's hit, once each. The body slides on the ground: up a step of 2 blocks, down a drop of 3; a higher step or a deeper drop stops it. | A skull sprite flying from the kill, a burst on each enemy it hits, a puff where it ends. |
| Bloodbath | effect | An enemy killed by a hit of the pack leaves a pool of blood (a thing) at the kill for 6 s. While the killer stands within `POOL_REACH` (1.5 blocks) of one of their own pools, their swings deal 20% more damage. | A blood-red circle on the ground for the pool's whole life; red dots under the player on each boosted swing. |
| Death Wish | keystone | While twice the player's health is below their max health, every hit of theirs deals 35% more damage (`weapons:combat/payload`). At or above half health, every heal of the pack (`weapons:health/mend`: ability heals, Life Steal, regen) is halved before Healing Efficiency. | A small blood-red flame over the player on each empowered hit. |
| Collateral | effect | For `COLLATERAL_TICKS` (8) ticks after Intimidating Cry throws them, each thrown enemy checks its way: another enemy within `COLLATERAL_REACH` (1 block) takes 100% of the thrower's weapon, or a solid block within `COLLATERAL_WALL` (0.9 blocks) behind it (away from the thrower) deals the thrown enemy 100% itself. One crash per throw. | A burst and a slam impact at the crash. |

To confirm:

- Tremor counts the whole fall from the highest point of the leap, so a leap off a cliff
  counts the cliff; a flat leap gains nothing because its own rise is matched by its fall
  before the fall is 2 blocks.
- Ragdoll reads "a swing" as a melee attack (`#attack_hit`): a kill by an ability or by a
  thing throws no body. A thrown body hits training dummies too.
- Bloodbath boosts only the player whose kill left the pool (the pool is a thing of theirs),
  and only swings (melee attacks), as the text says.
- Death Wish halves heals exactly at half health ("above it" read as "not below half", the
  same boundary Bloodthirst uses).
- Collateral does not let one thrown enemy crash into another thrown one: at the roar
  everything near is flying, and the text speaks of what they crash into, not of each other.

Not made: nothing of this style waits on mana; Bloodlust (P1) is a plain bonus to Life Steal,
made with the plain-bonus passives for every tree.
