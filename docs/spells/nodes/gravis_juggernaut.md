# Juggernaut nodes (Gravis)

The sub effects and the keystone of the Juggernaut style that act in game
(src/data/weapons/module/nodes/gravis_juggernaut.bolt; checks: tools/nodes/gravis_juggernaut.py).
All of them are **Proposed**. A node acts only while a Gravis weapon is in the hand. The
constants named below live at the top of the module and are to tune.

| Node | Kind | In game | Seen |
|---|---|---|---|
| Battering Ram | effect | When the charge of Bull Rush is stopped by a solid block in front of the player (RAM_WALL = 1.1 blocks ahead, at head height), once per charge: the enemies the charge carries take a hit of the weapon at 150%, on top of the charge's 130%, and the wall shakes: the other enemies within 3 blocks of the wall take 50%, on either side of it (the wall itself shakes, so it does not shield them). | A frost crack on the wall, a burst, an anvil blow, a heavy impact that shakes the view. |
| Deflect | effect | Every tick while Brace is up, the projectiles of the game (`#minecraft:impact_projectiles`) within DEFLECT_REACH = 3 blocks in the front half of the player are sent back: their motion is turned around and their owner becomes the bracing player, so they can hit who shot them. Each projectile is deflected once. | A frost spark on the projectile, a shield-block sound. |
| Choke Point | effect | In a passage 3 blocks wide or less (a solid block within 2 blocks on each side of the player, across their view, at chest height: CHOKE_SIDE = 1 block over the feet) every hit the player takes deals 20% less, and after each melee swing the enemies in the front half within CHOKE_REACH = 3 blocks that the swing did not strike take the same hit, when no block stands between them and the player (the swing does not go through the walls of the passage). | A frost spark over each enemy the widened swing reaches. |
| Living Fortress | keystone | Every hit the player takes deals 20% less (FORTRESS_TAKEN = 800), and every hit they roll deals 15% less (FORTRESS_DEALT = 850): swings, abilities and projectiles alike. | Nothing: a plain stat trade. |
| Spiked Armour | effect | When a melee blow of an enemy lands on the player (no projectile, fall, fire or explosion flag on the hit), the attacker takes a hit of the weapon at 30% (SPIKED_FACTOR = 300). The blow itself still lands in full. | Frost spikes on the attacker, a light cut impact. |

To confirm:

- Battering Ram reads "into a wall" as a solid block at head height right in front of the
  charging player; a one-block step does not count. The 50% shake spares the enemies that
  just took the 150%, so nobody is hit twice by one wall.
- Choke Point reads "your swings reach from wall to wall" as: the swing fills the passage
  section in front of you. The plain heavy swing already sweeps 120 degrees, which spans a
  3-block passage, so what the node adds is that nothing in the passage escapes: enemies the
  swing's rays cannot reach (behind a low arch, below the eye line) are struck too, at the
  swing's own factor. The extra damage of a Brace release (#s.add) is not repeated on them.
- Deflect turns the projectile's motion around instead of aiming it at the shooter: it flies
  back along the path it came by. The shooter is hit only if it stays on that path.
- Living Fortress scales the rolled hit, so the damage Brace stores and gives back is not
  reduced a second time.
- Spiked Armour spikes even a blow that Brace blocks: the enemy did hit the player.

Not made: nothing of this style waits; no node of it needs mana.
