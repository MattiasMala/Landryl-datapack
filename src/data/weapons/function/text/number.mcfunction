# Macro {sign, value, unit} → storage weapons:tmp string = "<sign><value><unit>".
# This is how an NBT number becomes text.
$data modify storage weapons:tmp string set value "$(sign)$(value)$(unit)"
