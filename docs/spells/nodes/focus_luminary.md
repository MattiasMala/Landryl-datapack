# Focus / Luminary: sub effects and keystone

All of these are **Proposed**. A node acts only while a Focus weapon is in the hand of its
player. "Your heals" are the heals the player gives with the weapon: Smite, Sanctuary,
Divine Ire, Divine Hymn and the Mending Bolt of the attacks. "Your spells" are the hits of
the weapon that are not a plain attack (no melee swing, no shot of an attack): the abilities,
the ultimates, and what they leave in the world. The constants named here are in
`src/data/weapons/module/nodes/focus_luminary.bolt`; the ones the texts do not give are to tune.

| Node | Kind | In game | Seen |
|---|---|---|---|
| Consecrated Ground | effect | A hit of a spell leaves a glowing ground where the enemy stood, for 5 s (`CONSECRATED_TICKS`, longer with Spell Duration). Each second, the owner and their allies within `CONSECRATED_REACH` (2 blocks) of it heal 2% of their max health (`CONSECRATED_HEAL`). A new ground within `CONSECRATED_SPACE` (2 blocks) of an old one of the same owner starts the old one over instead; a player keeps `CONSECRATED_MOST` (4) grounds at most, the oldest goes. | A golden circle turning on the ground; a small heal flash over each one healed. |
| Sunlit | effect | While the giver stands under the open sky (predicate `weapons:node/focus/under_sky`) and the day timeline is before its night marker (`SUNLIT_DUSK`, tick 13000 of `time query day`), the heals they give are 25% stronger (`SUNLIT_BOOST`, added before Healing Efficiency). | Nothing of its own: the heals are larger. |
| Guiding Light | effect | An ally one of the player's heals reaches (never the player themself) sends a spark at the enemy nearest to them within `GUIDE_RANGE` (10 blocks): a hit of the healer's weapon at 60% (`GUIDE_FACTOR`). | A golden line of dots from the ally to the enemy, a spark where it lands, a light blow. |
| Lantern | effect | Smite's pillar, Sanctuary's circle, each verse of Divine Hymn and the ring of a Halo bolt leave a `minecraft:light` block in the air where they shone (at the spot, or one block up; nowhere when neither is air), for 30 s (`LANTERN_TICKS`, longer with Spell Duration). The light goes out after that, when its owner leaves, puts the node or the weapon away, or when something replaces the block. Monsters do not spawn at block light, so the light itself is the rule. A new light within `LANTERN_SPACE` (1.5 blocks) of an old one of the same owner starts it over. | A spark when the light is set, a faint golden dot each second while it burns. |
| Benediction | keystone | The heals the player gives are 40% stronger (`BENEDICTION_HEAL`, added to Sunlit's 25% when both hold). Every hit of a spell of theirs deals 80% of its damage (`BENEDICTION_SPELL`). | Nothing of its own: the heals are larger, the spells weaker. |

To confirm

- Sunlit and Benediction read "your heals" as the five heals above, boosted where they are
  given; the heals of Consecrated Ground itself, Life Steal and Health Regen are not "your
  heals" and are not boosted (and do not send Guiding Light sparks): they are effects, not
  heals the player gives.
- Guiding Light fires only for healed players (allies with virtual health). A pet, summon or
  image healed by Sanctuary or Divine Hymn sends no spark: their heal does not pass through
  the player heal hook.
- Sunlit and Benediction add up (`+25% +40%`), they do not multiply; the sky and the day are
  read at the giver, at the moment of giving.
- "Your spells" includes the hits of the nodes themselves (a Guiding Light spark is a spell
  hit: it leaves Consecrated Ground and Benediction weakens it).
- Lantern reads "pillars and circles of light" as Smite, Sanctuary, Divine Hymn and Halo;
  Divine Ire's beam is level, neither a pillar nor a circle, and leaves no light.

Not made

- Nothing of this style waits. Blessing (Spell Efficiency) and Vigil (Health Regen) are
  plain bonuses and are not here: both are read centrally.
