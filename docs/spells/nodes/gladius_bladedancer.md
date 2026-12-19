# Bladedancer: sub effects, keystone and passives

The nodes of the Bladedancer style of the Gladius skill tree that are neither abilities,
ultimates, moveset changes nor plain bonuses (src/data/weapons/module/nodes/gladius_bladedancer.bolt,
landryl/nodes.py). Everything here is **Proposed**; a node acts only while a Gladius weapon is in
the hand of its player. The constants named below are at the top of the module and are to tune.

| Node | Kind | In game | Seen |
|---|---|---|---|
| Deflecting Wind | effect | Every tick of its flight, the blade of Wind Slash blows out the fire and soul fire blocks in a box one block around it, and pushes the game's projectiles within DEFLECT_REACH (1.5 blocks) aside: away from the blade at DEFLECT_SPEED (0.8 blocks a tick) and up at DEFLECT_LIFT (0.1). A projectile a player shot is never touched (as Cut the Line reads it). | A spark and the breeze's deflect sound on each pushed projectile. |
| Wall Kick | effect | A player off the ground, rising, with a wall within KICK_WALL (0.6 blocks) right ahead at chest height is kicked off it: the push preset `kick_3@` (landryl/abilities.py), 3 blocks back off the wall they face and up, once per flight (again after touching the ground). Their next attack within 2 s (KICK_SWEEP_TICKS, from the text) deals 60% more (KICK_FACTOR 1600, from the text), once. | A puff of wind at the wall and the breeze's jump sound; a burst on the stronger attack. |
| Slipstream | effect | When a dash of Dash Strike starts (either of the two), the enemies on a line 7 blocks ahead (the dash's length) are shoved in the player's direction at SLIP_SPEED (1.4 blocks a tick, sliding about the 3 blocks of the text) and up at SLIP_LIFT (0.1). | Wind-coloured dust on each dragged enemy. |
| Momentum | passive ×2 | For 3 s (MOMENTUM_TICKS, from the text) after a dash of Dash Strike, every hit the player's rolls deal (attacks and abilities alike) is MOMENTUM_PER_LEVEL (60 thousandths, the text's 6%) more per level. | A thin trail of wind dust on the player while it holds. |
| Cushion of Air | effect | A fall deals the player nothing, every time. Landing from GUST_FALL (5, from the text) blocks or more, measured in whole blocks from the top of the flight, shoves the enemies within GUST_REACH (4 blocks) away from the player at GUST_SPEED (1.8 blocks a tick, sliding about the 4 blocks of the text) and up at GUST_LIFT (0.3). | A puff and a soft sound on the softened fall; a ring of wind on the ground, the breeze's slide sound and a light shake on the gust. |
| Eye of the Storm | keystone | Every hit the player's rolls deal (attacks and abilities alike) is 30% more (EYE_AIR 1300, from the text) while their feet are off the ground, and 10% less (EYE_GROUND 900, from the text) while they stand on it. | Wind dust at the player on each hit rolled in the air. |

To confirm:

- Wall Kick reads "jumping against a wall" as rising in the air with a wall right ahead, and
  "your next sweep" as the next attack of the weapon (a thrust or a spin brought by a count
  uses the bonus too).
- Slipstream reads "your dashes" as the dashes of Dash Strike (the one-block step of Flowing
  Blade is a carry, not a dash) and drags the enemies when the dash starts, along its whole
  line at once.
- Momentum reads "after a dash" as after a dash of Dash Strike, and "+6% damage" as every hit
  of the player, not only attacks.
- Cushion of Air reads "pushes enemies 4 blocks away" as the push distance; the reach of the
  gust (GUST_REACH) is a choice.
- Eye of the Storm reads "in the air" as the feet off the ground (the game's own on-ground
  flag), and changes every hit the player rolls.
- Deflecting Wind blows out fire and soul fire blocks only (no candles or campfires), and
  pushes projectiles away from the blade rather than strictly perpendicular to it.

Not made:

- Nothing of this style waits. Breath Control (a plain bonus to Max Mana) is read centrally.
- Light Feet (−3% Spell Cooldown per level) is a plain bonus the pack reads centrally: not
  of this module.
