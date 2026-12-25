@tool
extends Control

var _o61cd1007 = load("res://addons/gut/editor_caret_context_notifier.gd")

@onready var _ctrls = {
	btn_script = $HBox / BtnRunScript, 
	btn_inner = $HBox / BtnRunInnerClass, 
	btn_method = $HBox / BtnRunMethod, 
	lbl_none = $HBox / LblNoneSelected, 
	arrow_1 = $HBox / Arrow1, 
	arrow_2 = $HBox / Arrow2
}

var _caret_notifier = null

var _last_info = {
	script = null, 
	inner_class = null, 
	method = null
}

var disabled = false:
	set(_0):
		disabled = _0
		if (is_inside_tree()):
			_ctrls.btn_script.disabled = _0
			_ctrls.btn_inner.disabled = _0
			_ctrls.btn_method.disabled = _0
var _o9d4a17b8 = "test_"
var _o173f71da = "Test"
var menu_manager = null:
	set(_1):
		menu_manager = _1
		menu_manager.run_script.connect(_on_BtnRunScript_pressed)
		menu_manager.run_at_cursor.connect(run_at_cursor)
		menu_manager.rerun.connect(rerun)
		menu_manager.run_inner_class.connect(_on_BtnRunInnerClass_pressed)
		menu_manager.run_test.connect(_on_BtnRunMethod_pressed)
		_odba99e34(_last_info)


signal run_tests(what)


func _ready():
	_ctrls.lbl_none.visible = true
	_ctrls.btn_script.visible = false
	_ctrls.btn_inner.visible = false
	_ctrls.btn_method.visible = false
	_ctrls.arrow_1.visible = false
	_ctrls.arrow_2.visible = false

	_caret_notifier = _o61cd1007.new()
	add_child(_caret_notifier)
	_caret_notifier.it_changed.connect(_ob46deb07)

	disabled = disabled


func _ob46deb07(_2):
	if (_2.is_test_script):
		_last_info = _2
		_odba99e34(_last_info)






func _odba99e34(_3):
	_ctrls.lbl_none.visible = false
	_ctrls.btn_script.visible = _3.script != null

	if (_3.script != null and _3.is_test_script):
		_ctrls.btn_script.text = _3.script.resource_path.get_file()

	_ctrls.btn_inner.visible = _3.inner_class != null
	_ctrls.arrow_1.visible = _3.inner_class != null
	_ctrls.btn_inner.text = str(_3.inner_class)
	_ctrls.btn_inner.tooltip_text = str("Run all tests in Inner-Test-Class ", _3.inner_class)

	var _4 = _3.method != null and _3.method.begins_with(_o9d4a17b8)
	_ctrls.btn_method.visible = _4
	_ctrls.arrow_2.visible = _4
	if (_4):
		_ctrls.btn_method.text = str(_3.method)
		_ctrls.btn_method.tooltip_text = str("Run test ", _3.method)

	if (menu_manager != null):
		menu_manager._ob58b5494("run_script", _3.script == null)
		menu_manager._ob58b5494("run_inner_class", _3.inner_class == null)
		menu_manager._ob58b5494("run_at_cursor", _3.script == null)
		menu_manager._ob58b5494("run_test", _4)
		menu_manager._ob58b5494("rerun", _last_run_info == {})



	_o931a54b6.call_deferred()


func _o931a54b6():
	custom_minimum_size.x = _ctrls.btn_method.size.x + _ctrls.btn_method.position.x

var _last_run_info = {}
func _emit_run_tests(_5):
	_last_run_info = _5.duplicate()
	run_tests.emit(_5)




func _on_BtnRunScript_pressed():
	var _6 = _last_info.duplicate()
	_6.script = _6.script.resource_path.get_file()
	_6.inner_class = null
	_6.method = null
	_emit_run_tests(_6)


func _on_BtnRunInnerClass_pressed():
	var _7 = _last_info.duplicate()
	_7.script = _7.script.resource_path.get_file()
	_7.method = null
	_emit_run_tests(_7)


func _on_BtnRunMethod_pressed():
	var _8 = _last_info.duplicate()
	_8.script = _8.script.resource_path.get_file()
	_emit_run_tests(_8)





func rerun():
	if (_last_run_info != {}):
		_emit_run_tests(_last_run_info)


func run_at_cursor():
	if (_ctrls.btn_method.visible):
		_on_BtnRunMethod_pressed()
	elif (_ctrls.btn_inner.visible):
		_on_BtnRunInnerClass_pressed()
	elif (_ctrls.btn_script.visible):
		_on_BtnRunScript_pressed()
	else:
		print("nothing selected")


func _ocb4a1ab9():
	return _ctrls.btn_script


func _o2fca1a92():
	return _ctrls.btn_inner


func _o61910700():
	return _ctrls.btn_method


func _odf36962f(_9):
	_caret_notifier._o173f71da = _9


func _o6fda21f0(_10):
	_caret_notifier._o64edb602 = _10.options.prefix
	_caret_notifier._oc9deb34b = _10.options.suffix
