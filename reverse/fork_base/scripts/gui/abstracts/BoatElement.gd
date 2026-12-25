class_name BoatElement

extends Button









@onready var icon_texture: TextureRect = $"Container/Icon"


@onready var name_label: Label = $"Container/Name"


@onready var state_label: Label = $"Container/State"






var key: String = ""






const _o0ed1a0f0: Color = Color(1, 0.85, 0.4, 1)






func populate(_0: Dictionary) -> void :
	key = _0.key

	name_label.text = tr(_0.get("name", ""))


	if _0.owned and _0.state == Modules.BoatState.Adrift:
		state_label.text = tr("SHIPYARD_ADRIFT")
	elif _0.selected:
		state_label.text = tr("SHIPYARD_ACTIVE")
	elif _0.owned:
		state_label.text = tr("SHIPYARD_OWNED")
	elif _0.get("pre_sale", false):
		state_label.text = tr("SHIPYARD_PRE_SALE")
	else:
		state_label.text = Utils._odaa9ab7d(_0.get("price", 0)) + "g"


	if not _0.owned and _0.get("pre_sale", false):
		state_label.add_theme_color_override("font_color", _o0ed1a0f0)
	else:
		state_label.remove_theme_color_override("font_color")

	var _1: Texture = Resources.get_item_icon(key)

	icon_texture.texture = _1
	icon_texture.visible = _1 != null
