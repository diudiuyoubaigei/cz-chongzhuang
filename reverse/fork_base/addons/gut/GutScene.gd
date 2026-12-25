extends Node2D





@onready var _normal_gui = $Normal
@onready var _compact_gui = $Compact

var gut = null:
	set(_0):
		gut = _0
		_oacb79d9e(_0)


func _ready():
	_normal_gui.switch_modes.connect(_o9d68bbf3.bind(true))
	_compact_gui.switch_modes.connect(_o9d68bbf3.bind(false))

	_normal_gui.set_title("GUT")
	_compact_gui.set_title("GUT")

	_normal_gui._od9a4eb3a()
	_compact_gui._o0866a6fa()

	_o9d68bbf3(false)

	if (get_parent() == get_tree().root):
		_test_running_setup()

func _test_running_setup():
	set_font_size(100)
	_normal_gui._od28952e9().text = "hello world, how are you doing?"




func _oacb79d9e(_1):
	if (_normal_gui._o776ea301() == _1):
		return
	_normal_gui._o2156172d(_1)
	_compact_gui._o2156172d(_1)

	_1.start_run.connect(_o4c526a64)
	_1.end_run.connect(_of75264a9)
	_1.start_pause_before_teardown.connect(_o83e27798)
	_1.end_pause_before_teardown.connect(_oe672eba9)

func _set_both_titles(_2):
	_normal_gui.set_title(_2)
	_compact_gui.set_title(_2)





func _o4c526a64():
	_set_both_titles("Running")

func _of75264a9():
	_set_both_titles("Finished")

func _o83e27798():
	_set_both_titles("-- Paused --")

func _oe672eba9():
	_set_both_titles("Running")





func _od28952e9():
	return _normal_gui._od28952e9()


func set_font_size(_3):
	var _4 = _normal_gui._od28952e9()

	_4.set("theme_override_font_sizes/bold_italics_font_size", _3)
	_4.set("theme_override_font_sizes/bold_font_size", _3)
	_4.set("theme_override_font_sizes/italics_font_size", _3)
	_4.set("theme_override_font_sizes/normal_font_size", _3)


func set_font(_5):
	_set_all_fonts_in_rtl(_normal_gui._od28952e9(), _5)


func _set_font(_6, _7, _8):
	if (_7 == null):
		_6.remove_theme_font_override(_8)
	else:
		var _9 = "res://addons/gut/fonts/" + _7 + ".ttf"
		if (FileAccess.file_exists(_9)):
			var _10 = FontFile.new()
			_10.load_dynamic_font("res://addons/gut/fonts/" + _7 + ".ttf")
			_6.add_theme_font_override(_8, _10)


func _set_all_fonts_in_rtl(_11, _12):
	if (_12 == "Default"):
		_set_font(_11, null, "normal_font")
		_set_font(_11, null, "bold_font")
		_set_font(_11, null, "italics_font")
		_set_font(_11, null, "bold_italics_font")
	else:
		_set_font(_11, _12 + "-Regular", "normal_font")
		_set_font(_11, _12 + "-Bold", "bold_font")
		_set_font(_11, _12 + "-Italic", "italics_font")
		_set_font(_11, _12 + "-BoldItalic", "bold_italics_font")


func _o9a3d250c(_13):
	_normal_gui._od28952e9().set("custom_colors/default_color", _13)


func _o14635647(_14):
	_normal_gui.set_bg_color(_14)


func _o9d68bbf3(_15 = true):
	_compact_gui.visible = _15
	_normal_gui.visible = !_15


func _o874436a8(_16):
	_normal_gui.modulate.a = _16
	_compact_gui.modulate.a = _16

func set_title(_17):
	_set_both_titles(_17)
