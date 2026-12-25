class_name PlayerStatRow

extends PanelContainer












@onready var name_label: Label = $"Elements/Name"


@onready var level_label: Label = $"Elements/Level"


@onready var rank_label: Label = $"Elements/Rank"


@onready var value_label: Label = $"Elements/Value"






var key: String = ""






const _ob7e1a674: Color = Color(0.95, 0.82, 0.35, 1)
const _of47bb435: Color = Color(0.85, 0.85, 0.85, 1)


const _oe8f8336e: int = 100








func populate(_0: Dictionary) -> void :
	key = _0.key

	var _1: int = int(_0.rank)
	var _2: int = int(_0.get("level", -1))

	name_label.text = _0.name
	rank_label.text = "#" + Utils._obad342f3(_1)
	value_label.text = Utils._obad342f3(int(_0.value))

	rank_label.add_theme_color_override("font_color", _ob7e1a674 if _1 <= _oe8f8336e else _of47bb435)

	level_label.text = str(_2) if _2 > 0 else ""
	level_label.visible = _2 > 0
