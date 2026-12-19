# Telum — Marksman: sub effects, keystone and passives

The nodes of the Marksman style that are neither abilities, ultimates nor moveset changes
(definitions/tree_telum.bolt; built in src/data/weapons/module/nodes/telum_marksman.bolt).
The style sharpens the archer's own shots: a hit knows whose it is by the sorting of the
Beastmaster module (#p.pet: 0 the archer's own, 1 a pet's, 2 a ballista's or a bomb's) and
whether it is an arrow by #p.arrow; a projectile also tells the hit how far it flew
(#p.steps) and whether it passes the light blocks (weapons.p.clear). All of this is
**Proposed**; the numbers a text does not give are constants at the top of the module, to
tune.

| Node | Kind | In game | Seen |
|---|---|---|---|
| High Ground | effect | Every hit the archer deals themselves (arrows and ability hits alike, never a pet's or a machine's) gains 8% (HIGH_BLOCK) for each whole block the archer stands above the enemy when the hit lands, up to 40% (HIGH_CAP). The height is the difference of the whole-block heights of the archer's and the enemy's feet. | A gold spark on the enemy when the height weighs. |
| Long Shot | effect | An arrow the archer shot themselves gains 5% (LONG_GAIN) for every whole 5 blocks (LONG_BLOCKS) it flew, measured by the arrow's own steps (#p.steps, half-block steps), up to 50% (LONG_CAP). Covers the main attack and the arrows of the abilities. | Gold dust at the hit when the flight weighs. |
| One Shot | keystone | An arrow of the archer on an enemy with not a point of health missing deals double (ONE_FULL); an arrow on a wounded enemy deals 10% less (ONE_LESS). So the first arrow doubles, and every later one is weaker until something heals the enemy whole again. Only arrows, only the archer's own. | A gold cross on the doubled hit. |
| Clear Line | effect | The projectiles of the archer fly through the blocks of the tag #weapons:clear_line: the leaves, the vines (hanging, cave, weeping and twisting), the fences and the iron bars. The arrow remembers it at the shot (weapons.p.clear), so it holds for the whole flight; solid walls still stop it. | A wisp of gold dust where the arrow passes a block. |
| Pin | effect | When an arrow of the archer kills, the body is thrown along the arrow's line (SHOVE PIN_SHOVE blocks a tick, lifted PIN_LIFT), and a carry flies on along that line, PIN_SUBSTEPS half-blocks a tick for at most PIN_TICKS ticks: the enemies within PIN_REACH of its line take 80% (PIN_FACTOR) of the archer's hit, each once, pushed along; at the first wall the carry bursts and the body is pinned there. It fades when the archer puts the bow away or loses the node. | A gold streak along the line, a spark on each enemy in the way, a gold burst and a slam at the wall. |

To confirm

- High Ground reads where the archer stands when the hit lands, not when the arrow left; it
  covers every hit the archer deals themselves, not only arrows ("damage" in the text).
- Long Shot counts the arrow's own steps, so a deflected or slow arrow counts what it really
  flew; whole bands only (24 blocks flown is four bands, +20%).
- One Shot's "first arrow" is read as "an arrow on an enemy at full health": an enemy healed
  back to full doubles again, and the 10% less applies to every arrow on a wounded enemy,
  whoever wounded it.
- Clear Line covers every projectile of the archer while a Telum weapon is in hand (they are
  all arrows or bolts); "fences" is the game's fence tag, without the gates.
- Pin cannot move a corpse the game is already burying: the body is thrown along the line
  with the arrow's push and the carry does the pinning; "pins it to the first wall" is the
  burst where the carry meets the wall.

Not made

- Nothing of this style waits: all five nodes are in the game. (Steady Hand and Fletcher are
  plain bonuses to Spell Range and Spell Homing, made for every tree together, and are not
  part of this module; no node of the style needs mana.)
