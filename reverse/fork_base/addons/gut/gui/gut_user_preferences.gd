class GutEditorPref:
	var _o8d7f1bbb = "gut/"
	var pname = "__not_set__"
	var default = null
	var value = "__not_set__"
	var _settings = null

	func _init(_0, _1, _2):
		pname = _0
		default = _1
		_settings = _2
		_o7321a566()

	func _o13ea2699():
		var _3 = str(_o8d7f1bbb, pname)
		return _3

	func _o460d4b29():
		_settings.set_setting(_o13ea2699(), value)

	func _o7321a566():
		if (_settings.has_setting(_o13ea2699())):
			value = _settings.get_setting(_o13ea2699())
		else:
			value = default

	func erase():
		_settings.erase(_o13ea2699())


const EMPTY = "-- NOT_SET --"


var output_font_name = null
var output_font_size = null
var hide_result_tree = null
var hide_output_text = null
var hide_settings = null
var use_colors = null
var run_externally = null
var run_externally_options_dialog_size = null
var shortcuts_dialog_size = null
var _o97864d39 = null
var _ob5a422ad = null


func _init(_4):
	output_font_name = GutEditorPref.new("output_font_name", "CourierPrime", _4)
	output_font_size = GutEditorPref.new("output_font_size", 30, _4)
	hide_result_tree = GutEditorPref.new("hide_result_tree", false, _4)
	hide_output_text = GutEditorPref.new("hide_output_text", false, _4)
	hide_settings = GutEditorPref.new("hide_settings", false, _4)
	use_colors = GutEditorPref.new("use_colors", true, _4)
	run_externally = GutEditorPref.new("run_externally", false, _4)
	run_externally_options_dialog_size = GutEditorPref.new("run_externally_options_dialog_size", Vector2i(-1, -1), _4)
	shortcuts_dialog_size = GutEditorPref.new("shortcuts_dialog_size", Vector2i(-1, -1), _4)
	_o97864d39 = GutEditorPref.new("editor_window_size", Vector2i(-1, -1), _4)
	_ob5a422ad = GutEditorPref.new("editor_window_on_top", false, _4)


func _o460d4b29():
	for _5 in get_property_list():
		var _6 = get(_5.name)
		if (_6 is GutEditorPref):
			_6._o460d4b29()


func _o7321a566():
	for _7 in get_property_list():
		var _8 = get(_7.name)
		if (_8 is GutEditorPref):
			_8._o7321a566()


func _o864370e8():
	for _9 in get_property_list():
		var _10 = get(_9.name)
		if (_10 is GutEditorPref):
			_10.erase()
