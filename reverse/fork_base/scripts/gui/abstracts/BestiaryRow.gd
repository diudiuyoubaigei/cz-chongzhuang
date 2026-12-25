class_name BestiaryRow

extends Button












@onready var portrait: TextureRect = $"Elements/Portrait"


@onready var name_label: Label = $"Elements/Name"


@onready var _oe3890c80: HBoxContainer = $"Elements/Pips"


@onready var _o31f19ada: Label = $"Elements/Kills"


@onready var tooltip: Tooltip = $"Container"






var key: String = ""


var _od9b3e060: String = ""


var category: String = ""


var difficulty: String = ""


var stage: int = 0


var completed: bool = false






const _ofc78ab0a: Color = Color(0.3, 0.8, 0.3, 1)


const _od06968c5: Color = Color(1, 1, 1, 1)


const _o2a32d5f4: Color = Color(0.55, 0.55, 0.55, 1)


const _o6132d16e: Color = Color(0.05, 0.05, 0.05, 1)


const _o144c64ba: Color = Color(1, 1, 0, 1)
const _o15852786: Color = Color(1, 1, 1, 0.16)


const _o64236fdb: int = 4






func _ready() -> void :
	for _0 in range(_o64236fdb):
		var _1: ColorRect = ColorRect.new()

		_1.custom_minimum_size = Vector2(4, 4)
		_1.size_flags_vertical = SIZE_SHRINK_CENTER
		_1.mouse_filter = MOUSE_FILTER_IGNORE

		_oe3890c80.add_child(_1)




func populate(_2: Dictionary) -> void :
	key = _2.key
	category = _2.get("category", "")
	difficulty = _2.get("difficulty", "")
	stage = _2.get("stage", 0)
	completed = _2.get("completed", false)

	_od9b3e060 = String(_2.name).to_lower()

	var _3: bool = stage > 0

	portrait.texture = Resources._of790dd8f(key)
	portrait.modulate = Color.WHITE if _3 else _o6132d16e

	name_label.text = _2.name if _3 else "???"
	name_label.add_theme_color_override("font_color", resolve_colour(_3))


	tooltip.set_text(name_label.text)

	_o31f19ada.text = str(_2.get("kills", 0)) if _3 and _2.get("kills", 0) > 0 else ""

	_oe3890c80.visible = _3

	for _4 in range(_oe3890c80.get_child_count()):
		(_oe3890c80.get_child(_4) as ColorRect).color = _o144c64ba if stage > _4 else _o15852786





func resolve_colour(_5: bool) -> Color:
	if not _5:
		return _o2a32d5f4

	return _ofc78ab0a if completed else _od06968c5
