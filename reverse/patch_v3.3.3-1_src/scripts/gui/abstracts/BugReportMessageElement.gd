class_name BugReportMessageElement

extends PanelContainer









@onready var _o6cce9e90: Label = $"Content/Header/Author"


@onready var date_label: Label = $"Content/Header/Date"


@onready var _o16bbbc07: Label = $"Content/Body"






@export var staff_plate: StyleBox






const _o66031b9d: Color = Color(0.8, 0.8, 0.8, 1)
const _o0a69fafc: Color = Color(1, 0.82, 0.35, 1)


const _oe92c1e4a: int = 1


const _o69729341: int = 1000


const _o8743dcfc: int = 16






func setup(_0: Dictionary) -> void :
	var _1: bool = int(_0.sender) == _oe92c1e4a

	_o6cce9e90.text = tr(Str.d("x8caWldWLmdiSZi7xPVWbCTK+w==")) % Modules.NAME if _1 else Modules.DISPLAY_NAME
	_o6cce9e90.add_theme_color_override(Str.d("mnJwxttWLvtITz0NAc0="), _o0a69fafc if _1 else _o66031b9d)

	if _1 and staff_plate != null:
		add_theme_stylebox_override(Str.d("MCzr24isFXvQ"), staff_plate)


	date_label.text = Time.get_datetime_string_from_unix_time(int(_0.created_at / _o69729341), true).substr(0, _o8743dcfc)
	date_label.add_theme_color_override(Str.d("mnJwxttWLvtITz0NAc0="), _o66031b9d)

	_o16bbbc07.text = _0.body
