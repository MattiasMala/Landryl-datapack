# Crusader: sub effects and keystone

The nodes of the Crusader style of the Gladius skill tree that are neither abilities,
ultimates, moveset changes nor plain bonuses (`landryl/nodes.py`,
`src/data/weapons/module/nodes/gladius_crusader.bolt`). Everything here is **Proposed**; the
numbers the texts do not give are marked "to tune" and live as constants at the top of the
module.

| Node | Kind | In game | Seen |
|---|---|---|---|
| Beacon | effect | Wherever the hammer of Judgment ends its flight (on an enemy, on a block, or spent), it stays standing as a thing of its owner for 6 s (`BEACON_TICKS`, longer with Spell Duration). Every 10 ticks (`BEACON_EVERY`, to tune) every enemy within 3 blocks of it (`BEACON_REACH`) is judged: the 8 s mark of Judgment, so the owner's hits on it heal them 3% of the damage. | The gold hammer model standing where it landed, lit bright, a beam from the sky when it lands, gold dust while it stands, the Judgment icon over each judged enemy. |
| Daybreak | effect | Under the open sky by day (the predicate `weapons:daybreak`: can see the sky, and the overworld clock within 0..12541), the bolts of light land a second time. The bolts of light are the bolts of Avenging Wrath (each second bolt deals its 60% and heals its 2% of the max health again) and the blow of Crusader Strike (its 180% lands again; its heal is of the blow that hit, so it is not repeated). | A second sky beam on each enemy struck, the heal flash of the second volley. |
| Hallowed Ground | effect | Each enemy that a hit of the pack kills within the current reach of the player's Consecration gives that ground 2 s more life (`HALLOW_LONGER` on `weapons.t.life`) and 1 more block of reach (`HALLOW_WIDER`, kept on the thing in `weapons.a.hallowed_ground.wider`). The wider ground deals its once-a-second 40% on the added ring too, and shelters its owner standing on it. | A gold ring pulse on the ground each time it grows, the resonate chime. |
| Retribution | effect | When Guard Stance blocks a hit from the front, half of the damage it blocked (the 60% the guard took away) is dealt back to the attacker as a flat hit of the pack (`RETRIBUTION_BACK`). | A gold spark on the attacker, the shield sound. |
| Selfless | keystone | Every heal of the pack the player receives with a Gladius weapon in hand (an ability of the tree, Crusader Strike, Life Steal, Health Regen) also heals the player allies within 6 blocks (`SELFLESS_REACH`) for the same amount, before either side's Healing Efficiency, and the player keeps only 60% of it (`SELFLESS_KEPT`). | The gold heal flash over each ally healed. |

To confirm:

- Daybreak reads "your bolts of light" as the bolts of Avenging Wrath and the blow of
  Crusader Strike, and "strike twice" as their damage landing a second time; the heal of
  Avenging Wrath belongs to each bolt and so doubles, the heal of Crusader Strike belongs to
  the blow and does not.
- Beacon stays on any landing, not only when the hammer hit an enemy.
- Hallowed Ground counts a death within the ground's plain reach (base plus growth); the
  Spell Range of the owner widens the damage ring each second but is not applied to the
  death check or to the owner-shelter check, as the original shelter line does not apply it.
- Selfless shares with player allies only: a pet, summon or image has no raw health of the
  pack to receive a flat amount.
- Retribution recovers the blocked share from the reduced hit with the guard's own ratio
  (`GUARD_TAKEN` of `move/gladius/attack.mcfunction`), so tuning the guard keeps it true.

Not made: nothing of this style waits (Devotion is a plain bonus read centrally; no node of
this style needs mana).
