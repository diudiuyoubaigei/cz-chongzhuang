class_name TrophyElement

extends Button















@onready var item_icon: TextureRect = $"Container/Frame/Icon"


@onready var name_label: Label = $"Container/Name"


@onready var _o01a075cb: Label = $"Container/Weight"


@onready var tokens_label: Label = $"Container/Tokens"






var slot: int = -1


var tokens: int = 0


var key: String = ""



var mine: bool = false






const _o86bfd4dd: float = 1000.0


const _o7f934f6c: Color = Color(1, 0.85, 0.4, 1)


const _o86cff617: Color = Color(1, 1, 1, 1)








func populate(_0: Dictionary) -> void :
	slot = int(_0.slot)
	tokens = int(_0.tokens)
	key = String(_0.key)
	mine = bool(_0.get("mine", false))

	var _1: Dictionary = Utils._o18db31c8(_0.key)

	item_icon.texture = Resources.get_item_icon(_0.key)
	name_label.text = _1.get("name", _0.key)
	_o01a075cb.text = _o36f59a86(int(_0.weight))
	tokens_label.text = Utils._obad342f3(tokens)

	var _2: bool = not String(_0.variant).is_empty()

	name_label.add_theme_color_override("font_color", _o7f934f6c if _2 else _o86cff617)






func _o36f59a86(_3: int) -> String:
	if _3 < _o86bfd4dd:
		return tr("F_RECORDS_GRAMS") % Utils._obad342f3(_3)

	return tr("F_RECORDS_KILOGRAMS") % ("%.1f" % (_3 / _o86bfd4dd))
