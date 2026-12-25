@tool
extends Control

const _od5681bab = "res://.gut_editor_config.json"

var _o77243a3c = load("res://addons/gut/gut_config.gd")
var _odf6ca674 = load("res://addons/gut/gui/GutRunner.tscn")
var _o3c81ad4f = load("res://addons/gut/gui/gut_config_gui.gd")

var _config = _o77243a3c.new()
var _of06b4335 = null
var _o948365a8 = null
var _o56300330: TreeItem = null

var _ode4003e4 = load("res://addons/gut/images/Script.svg")
var _o8f9c4801 = load("res://addons/gut/images/Folder.svg")

var _ofa1e3108 = {}
var _o9384403b = {}

const _ofd3ba578 = "Script"
const _ob383956e = "Directory"

@onready var _ctrls = {
	run_tests_button = $VBox / Buttons / RunTests, 
	run_selected = $VBox / Buttons / RunSelected, 
	test_tree = $VBox / Tabs / Tests, 
	settings_vbox = $VBox / Tabs / SettingsScroll / Settings, 
	tabs = $VBox / Tabs, 
	bg = $Bg
}

@export var bg_color: Color = Color(0.36, 0.36, 0.36):
	get: return bg_color
	set(_0):
		bg_color = _0
		if (is_inside_tree()):
			$Bg.color = bg_color


func _ready():
	if Engine.is_editor_hint():
		return

	_o948365a8 = _odf6ca674.instantiate()
	$Bg.color = bg_color
	_ctrls.tabs.set_tab_title(0, "Tests")
	_ctrls.tabs.set_tab_title(1, "Settings")

	_of06b4335 = _o3c81ad4f.new(_ctrls.settings_vbox)

	_ctrls.test_tree.hide_root = true
	add_child(_o948365a8)



	call_deferred("_post_ready")


func _draw():
	if Engine.is_editor_hint():
		return

	var _1 = _o948365a8._o776ea301()
	if ( !_1.is_running()):
		var _2 = Rect2(Vector2(0, 0), get_rect().size)
		draw_rect(_2, Color.BLACK, false, 2)


func _post_ready():
	var _3 = _o948365a8._o776ea301()
	_3.start_run.connect(_ob6365dd5)
	_3.end_run.connect(_odddc8f44)
	_of800eb67()


func _offa7b37a(_4, _5, _6 = null):
	var _7 = {
		type = _ofd3ba578, 
		script = _5.path, 
		inner_class = _5.inner_class_name, 
		test = ""
	}

	if (_6 != null):
		_7.test = _6.name

	_4.set_metadata(0, _7)


func _o539f75fa(_8, _9, _10):
	var _11 = {
		type = _ob383956e, 
		path = _9, 
		temp_item = _10
	}
	_8.set_metadata(0, _11)


func _o26c96138(_12, _13):
	if ( !_ofa1e3108.has(_12.path)):
		var _14 = _ctrls.test_tree.create_item(_13)
		_14.set_text(0, _12.path.get_file())
		_14.set_icon(0, _ode4003e4)
		_ofa1e3108[_12.path] = _14
		_offa7b37a(_14, _12)

	return _ofa1e3108[_12.path]


func _oea943470(_15):
	var _16 = _o56300330
	if ( !_o9384403b.has(_15)):

		var _17: TreeItem = null
		if (_16 != _o56300330):
			_17 = _16.create_child(0)
		else:
			_17 = _16.create_child()

		_o9384403b[_15] = _17
		_17.collapsed = false
		_17.set_text(0, _15)
		_17.set_icon(0, _o8f9c4801)
		_17.set_icon_modulate(0, Color.ROYAL_BLUE)



		var _18 = _17.create_child()
		_18.set_text(0, "<temp>")

		_o539f75fa(_17, _15, _18)

	return _o9384403b[_15]


func _o225dc8e4(_19):
	var _20 = 0
	var _21 = null



	for _22 in _o9384403b.keys():
		if (_19 != _22 and _19.begins_with(_22) and _22.length() > _20):
			_20 = _22.length()
			_21 = _o9384403b[_22]

	var _23 = null
	if (_21 != null):
		_23 = _21.get_metadata(0).temp_item
	return _23


func _o325f235d():
	var _24 = _o9384403b.keys()
	_24.sort()
	for _25 in _o9384403b.keys():
		var _26 = _o9384403b[_25]
		_26.collapsed = false
		var _27 = _o225dc8e4(_25)
		if (_27 != null):
			_26.move_before(_27)
			var _28 = _25.substr(_27.get_parent().get_metadata(0).path.length())
			_26.set_text(0, _28)


func _o775e55ed():
	for _29 in _o9384403b.keys():
		var _30 = _o9384403b[_29].get_metadata(0).temp_item
		_o9384403b[_29].remove_child(_30)


func _add_dir_and_script_tree_items():
	var _31: Tree = _ctrls.test_tree
	_31.clear()
	_o56300330 = _ctrls.test_tree.create_item()

	var _32 = _o948365a8._o776ea301()._o1312b19b().scripts
	for _33 in _32:
		var _34 = _oea943470(_33.path.get_base_dir())
		var _35 = _o26c96138(_33, _34)

		if (_33.inner_class_name != ""):
			var _36 = _31.create_item(_35)
			_36.set_text(0, _33.inner_class_name)
			_offa7b37a(_36, _33)
			_35 = _36

		for _37 in _33.tests:
			var _38 = _31.create_item(_35)
			_38.set_text(0, _37.name)
			_offa7b37a(_38, _33, _37)


func _o5a6725e2():
	_add_dir_and_script_tree_items()
	_o56300330.set_collapsed_recursive(true)
	_o56300330.set_collapsed(false)
	_o325f235d()
	_o775e55ed()


func _of800eb67():
	_config._o4a971c07(_o948365a8._o776ea301())
	_o948365a8._oc6bbc990(_config)
	_o5a6725e2()




func _ob6365dd5():
	_ctrls.run_tests_button.disabled = true
	_ctrls.run_selected.visible = false
	_ctrls.tabs.visible = false
	_ctrls.bg.visible = false
	_ctrls.run_tests_button.text = "Running"
	queue_redraw()


func _odddc8f44():
	_ctrls.run_tests_button.disabled = false
	_ctrls.run_selected.visible = true
	_ctrls.tabs.visible = true
	_ctrls.bg.visible = true
	_ctrls.run_tests_button.text = "Run All"
	queue_redraw()


func _on_run_tests_pressed():
	run_all()


func _on_run_selected_pressed():
	run_selected()


func _on_tests_item_activated():
	run_selected()




func _o776ea301():
	return _o948365a8._o776ea301()


func _odadccac5():
	return _config


func run_all():
	_config.options.selected = ""
	_config.options.inner_class_name = ""
	_config.options.unit_test_name = ""
	run_tests()


func run_tests(_39 = null):
	if (_39 == null):
		_config.options = _of06b4335._o3336e1f3(_config.options)
	else:
		_config.options = _39


	_config.options.should_exit_on_success = false
	_config.options.should_exit = false

	_o948365a8._o776ea301()._o1312b19b().clear()
	_o948365a8._oc6bbc990(_config)
	_o948365a8.run_tests()


func run_selected():
	var _40 = _ctrls.test_tree.get_selected()
	if (_40 == null):
		return

	var _41 = _of06b4335._o3336e1f3(_config.options)
	var _42 = _40.get_metadata(0)
	if (_42.type == _ofd3ba578):
		_41.selected = _42.script.get_file()
		_41.inner_class_name = _42.inner_class
		_41.unit_test_name = _42.test
	elif (_42.type == _ob383956e):
		_41.dirs = [_42.path]
		_41._o1fc80eee = true
		_41.selected = ""
		_41.inner_class_name = ""
		_41.unit_test_name = ""

	run_tests(_41)


func _o6d4d6aa4(_43):
	_config._o35ca053f(_43)
	_config.options.selected = ""
	_config.options.inner_class_name = ""
	_config.options.unit_test_name = ""
	_of06b4335.load_file(_43)
