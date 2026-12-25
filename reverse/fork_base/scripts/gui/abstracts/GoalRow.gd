class_name GoalRow

extends Button









@onready var name_label: Label = $"Elements/Top/Name"


@onready var _od56ad022: Label = $"Elements/Top/Hint"


@onready var bar: ProgressBar = $"Elements/Bar"


@onready var tooltip: Tooltip = $"Container"







static var _oc8d46fae: Gradient = _o3be19165()


var key: String = ""






const _oe3d14858: int = 4
const _o835d980f: Color = Color(0, 0, 0, 0.85)








func populate(_0: Dictionary) -> void :
	key = _0.get("key", "")

	name_label.text = _0.name
	_od56ad022.text = _0.hint


	tooltip.set_text(_0.name)

	bar.max_value = 1.0
	bar.value = clampf(_0.get("ratio", 0.0), 0.0, 1.0)

	bar.add_theme_stylebox_override("fill", _o90826c62(bar.value))






func _o90826c62(_1: float) -> StyleBoxFlat:
	var _2: StyleBoxFlat = StyleBoxFlat.new()

	_2.bg_color = _oc8d46fae.sample(_1)

	_2.border_width_left = 1
	_2.border_width_top = 1
	_2.border_width_right = 1
	_2.border_width_bottom = 1
	_2.border_color = _o835d980f

	_2.corner_radius_top_left = _oe3d14858
	_2.corner_radius_top_right = _oe3d14858
	_2.corner_radius_bottom_right = _oe3d14858
	_2.corner_radius_bottom_left = _oe3d14858

	return _2





static func _o3be19165() -> Gradient:
	var _3: Gradient = Gradient.new()

	_3.offsets = PackedFloat32Array([0.0, 0.18, 0.38, 0.58, 0.78, 0.92, 1.0])
	_3.colors = PackedColorArray([
		Color(0.78, 0.22, 0.24, 1), 
		Color(0.9, 0.42, 0.2, 1), 
		Color(0.95, 0.68, 0.22, 1), 
		Color(0.93, 0.87, 0.28, 1), 
		Color(0.62, 0.86, 0.32, 1), 
		Color(0.31, 0.84, 0.42, 1), 
		Color(0.36, 0.9, 0.74, 1)
	])

	return _3
