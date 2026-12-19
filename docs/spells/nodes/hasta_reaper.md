# Hasta / Reaper: sub effects and keystone

The nodes of the Reaper style that are neither abilities, ultimates, moveset changes nor
plain bonuses (src/data/weapons/module/nodes/hasta_reaper.bolt, checks in
tools/nodes/hasta_reaper.py). Everything here is **Proposed**. The souls are the counter of
Reap and Soul Rend (`weapons.a.souls`, 5 at most); every node acts only while a Hasta weapon
is in the hand.

| Node | Kind | In game | Seen |
|---|---|---|---|
| Blood Pact | keystone | With the node and a Hasta weapon in the hand, an ability's mana (after every change of its cost: Spell Cost, Rainmaker, a free cast) is paid in health instead, 1% of the max health for every 2 mana (`weapons:ability/mana/toll`: max health × cost / 200), and the ability needs no mana. It cannot be cast when the player has no more health than it costs: the action bar says "Not enough health". A refund gives the health back. | Nothing of its own: the health bar pays where the mana bar would. |
| Corpse Explosion | effect | An enemy a hit of the player kills leaves a charge on its body that bursts a second later (CORPSE_WAIT, 20 ticks): one hit of 120% of the weapon to the enemies within 3 blocks, pushed away. | A dark orb swells over the body, then a burst of shadow with the sound and shake of a dark blow. |
| Soul Lantern | effect | A soul gained past the cap stays on the ground for 10 s as a thing of the player (longer with Spell Duration). In Reap, the souls past the cap fall at the enemy hit nearest the player; in Night Harvest, where the enemy died. The owner walking within LANTERN_TAKE (1.2 blocks, to tune) of one takes it, only once they can carry a soul again; a full carrier leaves it. The weapon put away removes it with the other things. | A small shadow orb on the ground breathing soul particles; a puff and a soul sound when it is taken or fades. |
| Unhallowed Ground | effect | Where a shade of Army of the Dead ends its life, or a soul lantern fades untaken, the ground stays dark for 5 s (longer with Spell Duration): each second the enemies within UNHALLOWED_REACH (1.5 blocks, to tune) take one hit of 40% of the weapon, not pushed. | A dark circle on the ground with smoke wisps; a spark on each enemy it hits. |
| Night Harvest | effect | A kill by a hit of the player gives 2 souls when, at the body, it is night (ticks 13000-22999 of the overworld clock) or no sky is above. The cap still holds; with Soul Lantern the souls past it stay where the enemy died. | Soul particles and the soul sound over the body; the soul orbs over the player grow. |

To confirm:

- Soul Lantern reads "a soul you cannot carry" as any soul gained past the cap, from Reap or
  from Night Harvest; one sweep's spare souls all fall at the enemy hit nearest the player.
- Soul Lantern is not taken while the carrier is full: the soul waits out its 10 s instead.
- Unhallowed Ground reads "a soul fades" as a soul lantern nobody took; souls spent on Soul
  Rend or lost with the weapon leave no ground. A shade removed early (a seventh shade rising,
  the owner leaving or changing weapon) leaves no ground either: only one whose time runs out.
- Night Harvest reads "at night, and anywhere with no sky above" as either of the two.
- Blood Pact reads "cannot be cast" strictly: the health left must be more than the toll, so
  the pact never kills; the slot of the HUD (`weapons.mana_short`) is marked when the health
  cannot pay, though no mana is asked for.
