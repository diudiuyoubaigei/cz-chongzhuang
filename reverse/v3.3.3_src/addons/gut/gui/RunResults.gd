@tool
extends Control

var GutEditorGlobals = load("res://addons/gut/gui/editor_globals.gd")

var _interface = null
var _output_control = null

@onready var _ctrls = {
	tree = $VBox / Output / Scroll / Tree, 
	toolbar = {
		toolbar = $VBox / Toolbar, 
		collapse = $VBox / Toolbar / Collapse, 
		collapse_all = $VBox / Toolbar / CollapseAll, 
		expand = $VBox / Toolbar / Expand, 
		expand_all = $VBox / Toolbar / ExpandAll, 
		hide_passing = $VBox / Toolbar / HidePassing, 
		show_script = $VBox / Toolbar / ShowScript, 
		scroll_output = $VBox / Toolbar / ScrollOutput
	}
}

func _ready():
	if (get_parent() is SubViewport):
		return

	var _0 = null
	if ($FontSampler.get_label_settings() == null):
		_0 = get_theme_default_font()
	else:
		_0 = $FontSampler.get_label_settings().font
	var _1 = _0.get_string_size("000 of 000 passed")
	_ctrls.tree._o01c3c209(_1.x)

	_o431a5480(_ctrls.toolbar.collapse, "CollapseTree", "c")
	_o431a5480(_ctrls.toolbar.collapse_all, "CollapseTree", "c")
	_o431a5480(_ctrls.toolbar.expand, "ExpandTree", "e")
	_o431a5480(_ctrls.toolbar.expand_all, "ExpandTree", "e")
	_o431a5480(_ctrls.toolbar.show_script, "Script", "ss")
	_o431a5480(_ctrls.toolbar.scroll_output, "Font", "so")

	_ctrls.tree.hide_passing = true
	_ctrls.toolbar.hide_passing.button_pressed = false
	_ctrls.tree._o202d5eeb = true
	_ctrls.tree.selected.connect(_ofe67f788)

	if (get_parent() == get_tree().root):
		_test_running_setup()

	call_deferred("_update_min_width")


func _test_running_setup():
	_ctrls.tree.hide_passing = true
	_ctrls.tree._o202d5eeb = true

	_ctrls.toolbar.hide_passing.text = "[hp]"
	_ctrls.tree._o9fd64cb4(GutEditorGlobals._o2aa9832d)


func _o431a5480(_2, _3, _4):
	if (Engine.is_editor_hint()):
		_2.icon = get_theme_icon(_3, "EditorIcons")
	else:
		_2.text = str("[", _4, "]")


func _update_min_width():
	custom_minimum_size.x = _ctrls.toolbar.toolbar.size.x


func _o5ce1170d(_5, _6):
	if (_interface == null):
		print("Too soon, wait a bit and try again.")
		return

	var _7 = load(_5)
	if (_6 != null and _6 != -1):
		_interface.edit_script(_7, _6)
	else:
		_interface.edit_script(_7)

	if (_ctrls.toolbar.show_script.pressed):
		_interface.set_main_screen_editor("Script")








func _oed82c231(_8, _9):
	if (_9 == null):
		print("No Text editor to get line number for")
		return 0;

	var _10 = null
	var _11 = Vector2i(0, 0)
	var _12 = 0

	var _13 = 0
	var _14 = true
	while (_13 < _8.size() and _14):
		_10 = _9.search(_8[_13], _12, _11.y, _11.x)
		if (_10.x != -1):
			_11 = _10
		else:
			_14 = false
		_13 += 1

	return _11.y


func _goto_code(_15, _16, _17 = "", _18 = ""):
	if (_interface == null):
		print("going to ", [_15, _16, _17, _18])
		return

	_o5ce1170d(_15, _16)
	if (_16 == -1):
		var _19 = []
		if (_18 != ""):
			_19.append(_18)

		if (_17 != ""):
			_19.append(_17)

		await get_tree().process_frame
		_16 = _oed82c231(_19, 
			_interface.get_script_editor().get_current_editor().get_base_editor())
		if (_16 != null and _16 != -1):
			_interface.get_script_editor().goto_line(_16)


func _goto_output(_20, _21, _22):
	if (_output_control == null):
		return

	var _23 = [_20]

	if (_22 != ""):
		_23.append(_22)

	if (_21 != ""):
		_23.append(_21)

	var _24 = _oed82c231(_23, _output_control._oe64fde96())
	if (_24 != null and _24 != -1):
		_output_control.scroll_to_line(_24)







func _on_Collapse_pressed():
	collapse_selected()


func _on_Expand_pressed():
	expand_selected()


func _on_CollapseAll_pressed():
	collapse_all()


func _on_ExpandAll_pressed():
	expand_all()


func _on_Hide_Passing_pressed():
	_ctrls.tree.hide_passing = !_ctrls.toolbar.hide_passing.button_pressed
	_ctrls.tree._o9fd64cb4(GutEditorGlobals._o2aa9832d)


func _ofe67f788(_25, _26, _27, _28):
	if (_ctrls.toolbar.show_script.button_pressed):
		_goto_code(_25, _28, _27, _26)
	if (_ctrls.toolbar.scroll_output.button_pressed):
		_goto_output(_25, _27, _26)







func add_centered_text(_29):
	_ctrls.tree.add_centered_text(_29)


func _o4e8b959e():
	_ctrls.tree._o4e8b959e()


func clear():
	_ctrls.tree.clear()
	_o4e8b959e()


func _o04b0ade2(_30):
	_interface = _30


func collapse_all():
	_ctrls.tree.collapse_all()


func expand_all():
	_ctrls.tree.expand_all()


func collapse_selected():
	var _31 = _ctrls.tree.get_selected()
	if (_31 != null):
		_ctrls.tree.set_collapsed_on_all(_31, true)


func expand_selected():
	var _32 = _ctrls.tree.get_selected()
	if (_32 != null):
		_ctrls.tree.set_collapsed_on_all(_32, false)


func _o94954542(_33):
	_ctrls.tree._o202d5eeb = _33


func set_font(_34, _35):
	pass











func _o155882c4(_36):
	_output_control = _36


func _oa55b3d48(_37):
	_ctrls.tree._oa55b3d48(_37)
