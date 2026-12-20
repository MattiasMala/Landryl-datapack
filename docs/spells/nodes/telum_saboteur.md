# Telum — Saboteur: sub effects, keystone and passives

The nodes of the Saboteur style that are neither abilities, ultimates nor moveset changes
(definitions/tree_telum.bolt; built in src/data/weapons/module/nodes/telum_saboteur.bolt).
"Your explosions" are (Proposed): the bomb of Explosive Arrow, a mine of Blast Mine, each of
the twenty blasts of Blast Rain, and the burst of the Lob. A ballista's bolts and the plain
arrows are shots, not explosions. Every one of these blasts runs one funnel of the style —
weapons:node/telum/blasts/begin as its owner right before it picks its targets, and
weapons:node/telum/blasts/done right after its hit — and all five nodes hang on that funnel,
so a new explosion only has to call it. A node acts only while a telum weapon is in the
owner's hand. All of this is **Proposed**; the numbers a text does not give are constants at
the top of the module, to tune.

| Node | Kind | In game | Seen |
|---|---|---|---|
| Scorched Earth | effect | Each blast leaves the ground at its centre burning for the text's 4 s (SCORCH_TICKS, a lasting thing: longer with Spell Duration). The patch covers SCORCH_REACH (2.5) blocks around the centre, further with Spell Range like any ground, and every SCORCH_EVERY (10) ticks the enemies on it take SCORCH_FACTOR (15%) of the owner's hit. The burning ground is not itself an explosion. | A fire burns on the spot (the model `fire`, SCORCH_SIZE 1.8 times its size, to tune: made smaller after the designer saw it in game); a small flame on each enemy it burns. |
| Blast Wave | effect | The enemies a blast struck are thrown away from its centre (WAVE_SHOVE 0.9 blocks a tick, lifted WAVE_LIFT). One with a wall within WAVE_WALL (2) blocks behind it, along the throw, is thrown into it and takes WAVE_MORE (the text's 60%) of that blast's damage as a second hit at once. | The throw; a burst and a slam on who crashes. |
| Demolitionist | keystone | Every blast reaches DEMO_MORE (the text's 40%) further, multiplied on top of the owner's Spell Range (through weapons.range_more, added before the blast picks its targets and taken back right after). The Lob's burst goes from 2 to LOB_BIG (3) blocks instead, since burst reaches are whole blocks. An owner standing inside their own blast loses a quarter (DEMO_SHARE) of the blast's rolled damage, taken straight off their virtual health with no reductions. | A burst on the owner when their own blast catches them. |
| Chain Reaction | effect | A blast sets off, within its own (possibly enlarged) reach: the owner's other bombs of Explosive Arrow (their fuse ends this tick, they blow on the next) and the owner's other mines (they blow at once, armed or not, and chain further). Any primed TNT there has its fuse cut to CHAIN_FUSE (10) ticks, never lengthened; TNT blocks within CHAIN_BLOCKS (3) blocks of the centre become primed TNT with the same short fuse. | The cascade of blasts; the TNT priming sound. |
| Salvage | effect | A ballista or a mine whose time runs out without having blown up, or that is destroyed, leaves its parts where it stood for the text's 10 s (SALVAGE_TICKS). Destroyed: torn down when its owner builds one more than the most at a time (2 ballistas, 4 mines: the oldest goes). The owner walking within SALVAGE_PICKUP (1.2) blocks picks them up: the next Ballista or Blast Mine they cast starts with its cooldown already over, once (free = no cooldown and no mana; Ballista and Blast Mine cost no mana, so the cooldown is all there is to waive). | A little ballista kit on the ground with a glint; a spark and a chime at the pickup and at the free cast. |

To confirm

- Which blasts count: Explosive Arrow, Blast Mine, Blast Rain's blasts and the Lob; not the
  ballista's bolts, not plain or scattered arrows.
- Blast Wave's "thrown into a wall" is read at the moment of the throw (a wall within
  WAVE_WALL blocks behind the enemy, along the throw): the model world has no physics, and in
  game the extra hit lands together with the blast rather than on a later collision.
- Demolitionist's "hurt you too" is read as: only when the owner stands inside the blast; the
  quarter is taken from virtual health directly (their own blast: armour does not soften it),
  and it can kill.
- Chain Reaction sets off even an unarmed mine ("sets off your other mines", read literally);
  "any TNT" covers primed TNT and TNT blocks near the centre, whoever placed them.
- Salvage reads "destroyed" (the designer: as the text) as the oldest ballista or mine torn
  down when one more than the most at a time is built: the texts of Ballista and Blast Mine
  ("stands for 15 s", "up to 2 at a time") leave enemies no way to break one. One removed
  because the weapon was put away goes with everything the abilities left, parts and all. A
  mine that blew up is consumed and leaves nothing.
- With both Pack Volley and the Lob, every fourth Lob is the volley's arrow and keeps the
  volley's landing: that shot calls the pets and is not a blast of the funnel.

Not made

- Nothing of this style waits. Tinkerer (-4% Spell Cooldown per level, a plain bonus, its
  text changed with mana: the Saboteur's abilities cost none), Long Fuse (Spell Duration) and Wide
  Blast (Spell Range) are plain bonuses, made for every tree together, and are not part of
  this module.
