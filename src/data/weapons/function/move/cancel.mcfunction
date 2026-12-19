# As a player whose held item changed (weapons:player/check): whatever the old weapon was
# doing ends. Its display goes, the counts of the moves start again, and every weapon of the
# player that was hidden in the hand is shown (the old one is in another slot now).
HIDDEN_SLOTS = ["weapon.mainhand", "weapon.offhand"]
for number in range(9):
    HIDDEN_SLOTS.append(f"hotbar.{number}")
for number in range(27):
    HIDDEN_SLOTS.append(f"inventory.{number}")

function weapons:move/display/mine
function weapons:ability/cancel
kill @e[type=minecraft:item_display, tag=weapons.mine]
for objective in ["weapons.move", "weapons.linger", "weapons.busy", "weapons.charge", "weapons.combo", "weapons.streak", "weapons.guarding", "weapons.guard", "weapons.barrage"]:
    scoreboard players set @s objective 0
attribute @s minecraft:knockback_resistance modifier remove weapons:planted
for slot_name in HIDDEN_SLOTS:
    execute if items entity @s slot_name *[minecraft:custom_model_data, minecraft:custom_data~{weapon: {}}] run item modify entity @s slot_name weapons:move/show
