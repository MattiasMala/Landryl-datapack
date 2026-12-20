# Pyromancer nodes (Focus)

What the sub effects and the keystone of the Pyromancer style do in game, as built
(src/data/weapons/module/nodes/focus_pyromancer.bolt). Everything here is **Proposed**, but what
is marked **Decided**. In
this style, "burning" is the mark the Flame Wall leaves on an enemy (`weapons.a.burning`:
3 s, 60% of the weapon's hit each second); Wildfire spreads that same mark. "Your flames on
the ground" are the crater of Meteor and the Flame Wall. "A fire spell" that can hit water is Fireball or
Meteor. "Your fire" in Pyre is the Fire part of every hit of the player.

| Node | Kind | In game | Seen |
|---|---|---|---|
| Wildfire | effect | Every tick, each enemy burning because of the player (the Flame Wall's mark, or one spread by this node) sets fire to the enemies within 2 blocks of it (the text), when the player holds a focus weapon. They get the same mark for 3 s (`WILDFIRE_BURN` is the wall's `BURN_TICKS`, imported), left by the same player, so the fire spreads on from them. | The flame icon of the burning mark over each enemy that catches fire, and a spark where it catches. |
| Fuel | effect | (**Decided** by the designer, as built: the Meteor crater and the Flame Wall are "your flames on the ground", and "wider" for the wall is a block more at each end, as the crater grows a block all around.) An enemy that dies within the flames of a Meteor crater or of a Flame Wall of the player feeds them: they burn 1 block wider (the text; `FUEL_WIDER_MOST` = 4 blocks more at most, a bound the commands need, **Decided** by the designer) and last 2 s longer (`FUEL_LONGER` = 40 ticks, the text). The crater grows 1 block around (its reach, before Spell Range; the enemy died in it when within that reach × the Spell Range of the owner): its burn (40% each second) reaches the wider ring too. The wall grows 1 block at each end: a new flame stands there, which lasts as long as the wall, and the wall sets on fire what touches it there and kindles the projectiles of its owner there too. An enemy died in the wall when it was within `FUEL_FLAME` (1.2) blocks of one of its flames. Any death in the flames counts, whoever struck the blow. | A burst of fire over the crater or the wall each time it feeds. The cracked ground of the crater is drawn as much wider; the new flames of the wall. |
| Steam | effect | A Fireball that bursts in or on water, or a Meteor that strikes it, raises a cloud of steam 4 blocks wide (`STEAM_WIDE`) where it hit, for 5 s (`STEAM_TICKS` = 100, longer with Spell Duration): the enemies in it take 60% of the weapon's hit each second (`STEAM_FACTOR`, the text). Projectiles fly through water, so the ball steams where it bursts, not where it crosses. | The cloud (the sprite `puff` in the fire palette) over the water, mist particles, a spark on each enemy scalded. |
| Backdraft | effect | An enemy that dies while burning because of the player explodes: 100% of the player's weapon hit (`BACKDRAFT_FACTOR`) to the enemies within 3 blocks (`BACKDRAFT_REACH`, the text), as a hit of who set the fire, one tick after the death (the killing blow cannot strike again while it is dealt). | A burst of fire where the enemy died, and the weight of a small blast. |
| Pyre | keystone | The Fire part of every hit of the player (`#hit.fire`, what the Ember passive boosts too) deals 30% more (`PYRE_MORE`), on attacks, abilities and burns alike. While at least one enemy burns because of the player, each full second of it costs them 1% of their max health; the count rests when nothing burns or the weapon is put away. The loss is plain health loss: it can kill. | A small flame over the player's head at each loss. |

To confirm:

- "Your fire deals 30% more damage" is read as the Fire element part of every hit, like the
  Fire Damage sub effect. The other reading (every hit of the fire abilities as a whole,
  elements and all) would need each fire hit marked as such.
- "While something burns because of you" is read as an enemy bearing the player's burning
  mark. The Flame Wall itself, the Meteor crater and the steam are not "something burning"
  for Pyre, so casting them costs nothing while they touch nobody.
- Pyre's health loss can kill the player (the text gives no floor).

Not made: nothing of this style waits; Inner Fire (Max Mana) and Fan the Flames (Spell
Duration) are plain bonuses outside this page.
