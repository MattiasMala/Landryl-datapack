# Hasta — Lancer: sub effects and keystone

What the nodes of the Lancer style that are neither abilities, ultimates nor moveset changes
do in game, as built in `src/data/weapons/module/nodes/hasta_lancer.bolt`. Everything here is
**Proposed**; the numbers that are not in a node's text are constants of that module, to tune.

| Node | Kind | In game | Seen |
|---|---|---|---|
| Line Them Up | effect | Before a thrust of the main attack lands (the thrust, its high return, the long thrust and the three prongs; not the sweeps), its targets are ordered by how far they stand from the player, up to `LINE_MOST` (8) of them. Each one after the first takes `LINE_PER` (200, the text's 20%) thousandths more per enemy before it in the line: the second +20%, the third +40%, and so on. | A green spark over each enemy the line made a hit stronger on. |
| Vault | effect | After a thrust while sprinting and looking down `VAULT_PITCH` (35) degrees or more, the player is launched with the `leap_5@` preset: 5 blocks along the ground (the text), aimed for their pitch. For `VAULT_TICKS` (30) ticks the landing is watched: the first tick back on the ground, an enemy within `VAULT_LAND` (1.5) blocks takes a hit of `VAULT_FACTOR` (1200, the text's 120%). | A green ring on the ground at the take-off, a green burst on the enemy landed on, trident sounds. |
| Reach Advantage | effect | An enemy that took a damaging hit while the player stands `PUSH_FROM` (4) blocks away or more is shoved straight away from them at `PUSH_SPEED` (0.4) blocks a tick with `PUSH_LIFT` (0.15) of lift — about 2 blocks, as one level of Knockback (the text's 2 blocks). For `LEDGE_TICKS` (60) ticks its fall is watched: back on the ground `SAFE_FALL` (3) + 1 blocks or more below the push, the player deals it the game's own fall damage of that fall again ((blocks − 3) health, × 25 virtual), doubling it. | A green puff on the pushed enemy, a green cross where it crashes down. |
| Far Shot | keystone | Every hit of the pack by the player is scaled by how far they stand from the enemy when it lands: within `FAR_FROM` (2) blocks it deals `FAR_LESS` (850, the text's 15% less); beyond it, `FAR_PER_BLOCK` (30) thousandths more per whole block of distance, up to `FAR_CAP` (300, the text's 30%) from 12 blocks out. | Nothing of its own. |
| Tripwire | effect | When one of the player's Wildfire Traps goes off, or an enemy walking through their Spearfield takes its hit, the player's other traps within `TRIP_REACH` (8) blocks of it go off too, at once — and theirs the next, in a chain. | Each chained trap blows with the trap's own burst and ring, after a tripwire click. |

To confirm:

- Line Them Up reads "the next one in the line" as the order of distance from the player at
  the moment the thrust lands, which is the order the thrust goes through them; the enemies
  are not required to stand exactly one behind the other.
- Vault reads "a thrust at the ground" as any thrust of the main attack with the view pitched
  `VAULT_PITCH` degrees or more below level, hit or miss, and "vaults you 5 blocks" as the
  pack's leap of 5 blocks along the ground. The landing hit needs the vault to end on an
  enemy within `VAULT_LAND` blocks.
- Reach Advantage pushes on every damaging hit of the pack from 4 blocks or more (attacks,
  abilities and things alike), and reads "double fall damage" as: the vanilla fall damage of
  the fall that follows the push is dealt a second time by the player, since the game's own
  half cannot be changed. The extra hit itself never pushes again.
- Far Shot measures the distance when the hit lands (a projectile hit counts the enemy's
  distance from the player, not the flight), and grows linearly by whole blocks: nothing
  changes between 2 and 3 blocks, the full 30% holds from 12 blocks out (`FAR_PER_BLOCK` to
  tune).
- Tripwire also fires traps that are not armed yet, and a chained trap chains further
  (within 8 blocks of each trap that goes off), which an enemy would expect of a minefield.

Not made:

- Trapper (P2) and Long Arm (P3) are plain bonuses the pack reads centrally.
