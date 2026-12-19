# Acies — Assassin: sub effects, keystone and passives

What the nodes of the Assassin style that are neither abilities, ultimates nor moveset
changes do in game, as built in `src/data/weapons/module/nodes/acies_assassin.bolt`.
Everything here is **Proposed**; the numbers that are not in a node's text are constants of
that module, to tune.

| Node | Kind | In game | Seen |
|---|---|---|---|
| Cold Blood | passive (2 levels) | A kill by any hit of the player with an Acies weapon in the hand arms it (`weapons.a.cold_blood_armed`). The next ability of theirs costs `COLD_BLOOD_PER_LEVEL` (150, the text's 15%) thousandths less per level: one that starts a cooldown for real (not from the test panel) starts it that much shorter and uses the kill up (hook `cooldown`); one that costs mana is that much cheaper (hook `mana`) and uses the kill up when it starts for real (hook `begun`). | Nothing of its own: the slot of the HUD fills back sooner, or the mana line falls less. |
| Pinned | effect | After every damaging hit of the player, the pushed enemy looks for `PROBE_TICKS` (5) ticks for a wall right behind it, on the far side from the player. Found one, it is held there for `PINNED_TICKS` (20) ticks (Slowness VII and its motion zeroed every tick), and the player's next hit on it within `PINNED_CRIT_TICKS` (60) ticks is a critical hit, once. | Blood spikes on the enemy when it is pinned, a blood cross when the promised critical hit lands, an anvil clink. |
| Death From Above | effect | Each tick the pack remembers the height a player with the node fell from (the top of a jump counts). An attack that hits while they are off the ground and below that height deals `DFA_PER_BLOCK` (150, the text's 15%) thousandths more per whole block fallen, capped at `DFA_CAP` (1500, the text's 150%); it also arms a window of `DFA_SAFE_TICKS` (100) ticks in which the next fall damage is set to 0, once. | A blood slash under the player on the falling hit, a blood puff at their feet when the landing deals nothing. |
| Killer Instinct | passive (2 levels) | A hit of the player on an enemy strictly below half of its max health deals `KI_PER_LEVEL` (60, the text's 6%) thousandths more per level bought. Applies to every hit of the pack, attacks and abilities alike. | Nothing of its own. |
| Bloodburst | effect | When a critical hit of the player kills an enemy, a one-tick carrier is left where it died; on the next tick every enemy within `BURST_BLOCKS` (3) takes half of the killing blow (`#dealt / 2`) as one flat hit. Bursts can chain if that hit crits and kills. | A blood burst where the enemy died, a cut impact. |
| Lethal Echo | effect | When any killing blow of the player lands, the nearest enemy within `ECHO_BLOCKS` (4) of the dead one takes half of that blow (`#dealt / 2`) as one flat hit on the next tick. Echoes halve again if they kill in turn. | A blood cross on the echoed enemy, a thrust impact. |
| Perfect Crime | keystone | Every critical hit of the player deals `CRIME_CRIT` (1300) thousandths of its damage, every other hit `CRIME_PLAIN` (800), on attacks and abilities alike, after marks and the other nodes have spoken. | Nothing of its own. |

To confirm:

- Pinned reads "your hits push" as every damaging hit (every hit of the pack knocks the
  enemy away from the attacker), and "against a wall" as a non-passable block right behind
  the enemy on the far side from the player, probed for a few ticks after the hit.
- Death From Above applies to attacks (the main hand), not to ability hits, and "breaks your
  fall" as: the first fall damage within 5 s of the falling hit is cancelled.
- Bloodburst's and Lethal Echo's "half of the killing blow" is half of the damage the killing
  hit dealt (overkill included), as a flat hit that the weapon's roll does not add to; it
  lands one tick after the kill.
- Perfect Crime and Killer Instinct scale every hit of the pack by that player, including
  the flat hits of Bloodburst and Lethal Echo.
- Cold Blood reads "its cooldown, or its mana" as: whichever one price the next ability has
  (an ability has a cooldown or a mana cost, never both). While armed, the reduced mana cost
  is also what the HUD's short slots and a cast's own check price with; only a real start
  spends the kill. A kill arms it whether or not an armed kill is already waiting (it does
  not stack), and a new kill while armed changes nothing.
