class_name TradeItemElement

extends PanelContainer









@onready var item_icon: TextureRect = $"Margin/Row/Frame/Icon"


@onready var name_label: Label = $"Margin/Row/Info/Name"


@onready var _o8f61da7d: Label = $"Margin/Row/Info/Enchantments"


@onready var count_label: Label = $"Margin/Row/Count"






const _o1cd51f87: Color = Color(1, 1, 0, 1)


const _o86cff617: Color = Color(1, 1, 1, 1)









func populate(_0: Dictionary, _1: bool = false) -> void :
	var _2: String = _0.key
	var _3: int = int(_0.count)
	var _4: Dictionary = Utils._o18db31c8(_2)


	item_icon.texture = Resources.get_item_icon(_2, _3)

	name_label.text = _4.get("name", _2)
	count_label.text = Utils._obad342f3(_3)

	var _5: String = _ofbd91760(_0.get("enchantments", {}))

	_o8f61da7d.text = _5
	_o8f61da7d.visible = not _5.is_empty()

	name_label.add_theme_color_override("font_color", _o1cd51f87 if _1 else _o86cff617)





func _ofbd91760(_6: Dictionary) -> String:
	var _7: PackedStringArray = []

	for _8 in _6:
		var _9: int = int(_6[_8].level) if "level" in _6[_8] else 0

		_7.append(Utils._o4c60e245(int(_8), _9))

	return ", ".join(_7)
