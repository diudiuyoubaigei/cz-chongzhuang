class_name BugReportElement

extends Button









@onready var content: VBoxContainer = $"Content"


@onready var _of7ec0c03: Label = $"Content/Header/Type"


@onready var status_label: Label = $"Content/Header/Status"


@onready var description_label: Label = $"Content/Footer/Description"


@onready var severity_label: Label = $"Content/Footer/Severity"


@onready var date_label: Label = $"Content/Footer/Date"






var report_id: String = ""






const _o66031b9d: Color = Color(0.8, 0.8, 0.8, 1)
const _odbc9c231: Color = Color(1, 0.82, 0.35, 1)


const _off1c8b7a: Color = Color(0.42, 0.68, 1, 1)
const _o5ff6ec89: Color = Color(1, 0.82, 0.35, 1)
const _o11888f4c: Color = Color(1, 0.6, 0.25, 1)
const _o933c95ea: Color = Color(0.45, 0.82, 0.45, 1)
const _oc4d7129e: Color = Color(0.62, 0.66, 0.72, 1)
const _oc7ce21c1: Color = Color(0.72, 0.56, 0.96, 1)
const _o7b8ccc52: Color = Color(0.86, 0.34, 0.34, 1)
const _o465b1e5f: Color = Color(0.38, 0.8, 0.78, 1)


const _o6c24585d: int = 6


const _oace246b0: int = 44


const _o72f6ccd4: String = "● "


const _o69729341: int = 1000






signal selected(id: String)






func _ready() -> void :
	pressed.connect(_o838523fd)


func setup(_0: Dictionary) -> void :
	report_id = _0.id


	var _1: bool = _0.get("unread", false)

	_of7ec0c03.text = (_o72f6ccd4 if _1 else "") + tr("BUG_TYPE_" + _0.type.to_upper())
	_of7ec0c03.add_theme_color_override("font_color", _odbc9c231 if _1 else _o66031b9d)

	date_label.text = Time.get_date_string_from_unix_time(int(_0.created_at / _o69729341))
	date_label.add_theme_color_override("font_color", _o66031b9d)

	status_label.text = tr("BUG_STATUS_" + _0.status.to_upper())
	status_label.add_theme_color_override("font_color", _o4580e828(_0.status))


	var _2: String = _0.get("severity", "")

	if _2 == "":
		severity_label.hide()
	else:
		var _3: int = int(_0.get("points", 0))
		severity_label.text = tr("BUG_SEVERITY_" + _2.to_upper()) + ((" +" + str(_3)) if _3 > 0 else "")
		severity_label.add_theme_color_override("font_color", _o66031b9d)
		severity_label.show()

	description_label.text = _0.description
	description_label.add_theme_color_override("font_color", _o66031b9d)



	custom_minimum_size.y = max(content.get_combined_minimum_size().y + _o6c24585d, _oace246b0)



static func _o4580e828(_4: String) -> Color:
	match _4:
		"open":
			return _off1c8b7a
		"in_progress":
			return _o5ff6ec89
		"needs_info":
			return _o11888f4c
		"resolved":
			return _o933c95ea
		"not_a_bug":
			return _oc4d7129e
		"cannot_reproduce":
			return _oc7ce21c1
		"wont_fix":
			return _o7b8ccc52
		"duplicate":
			return _o465b1e5f
		_:
			return _o66031b9d


func _o838523fd() -> void :
	selected.emit(report_id)
