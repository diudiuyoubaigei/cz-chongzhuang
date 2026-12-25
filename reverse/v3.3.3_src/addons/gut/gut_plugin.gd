@tool
extends EditorPlugin

var _o57c5560a = load("res://addons/gut/version_conversion.gd")
var _oaef33d38 = load("res://addons/gut/gut_menu.gd")
var _o870a095b = preload("res://addons/gut/gui/GutBottomPanel.tscn")
var GutEditorGlobals = load("res://addons/gut/gui/editor_globals.gd")
var _o06f44e95 = load("res://addons/gut/gui/gut_dock.gd")
var _o217b39aa = load("res://addons/gut/gui/update_required.tscn")
var _of35c8691 = load("res://addons/gut/gui/check_for_update.tscn")

var _bottom_panel: Control = null
var _od125c1b9 = null
var _o5e83a04e = null
var _of78047f2 = null
var _dock_mode = "none"
var _gut_dock = null
var _update_required = null
var _check_for_update = null


func _init():
	if (_o57c5560a._o55ffb46c()):
		return





func _o639dfa00():
	_check_for_update = _of35c8691.instantiate()
	var _0 = true

	_update_required = _o217b39aa.instantiate()
	get_tree().root.add_child(_update_required)
	_update_required._o6b4f00dd(_check_for_update)

	if ( !_check_for_update.update_detector._oa9457c0f()):
		_update_required.popup_centered()
		await (_update_required.closed)

		if ( !_update_required.should_continue):
			_0 = false

	_update_required.remove_child(_check_for_update)
	_update_required.queue_free()

	return _0


func _enter_tree():
	if ( !_o5dcd696e()):
		return

	var _1 = await _o639dfa00()
	if ( !_1):
		print("GUT loading canceled.  Restart editor to try loading again.")
		return

	_bottom_panel = _o870a095b.instantiate()
	_o3c1c0b02()













	await get_tree().create_timer(1).timeout




	_check_for_update.visible = false
	_bottom_panel.add_child(_check_for_update)
	var _2 = _check_for_update.update_detector._o34a043a1()
	if (_2 >= 1):
		_check_for_update.update_detector._oa539c4e8(true)

	_bottom_panel._o04b0ade2(get_editor_interface())
	_bottom_panel._o1be4cf98(self)
	_bottom_panel._o124bf9ee()

	_od125c1b9 = _oaef33d38.new()
	_bottom_panel._ctrls.run_at_cursor.menu_manager = _od125c1b9
	_bottom_panel.menu_manager = _od125c1b9
	add_tool_submenu_item("GUT", _od125c1b9.sub_menu)

	GutEditorGlobals._o19faf94c = self


func _o5dcd696e():
	var _3 = load("res://addons/gut/gui/editor_globals.gd")
	_3._o84583db9()

	if (_o57c5560a._o55ffb46c()):
		return false

	_o57c5560a.convert()
	return true


func _o3c1c0b02():
	_gut_dock = _o06f44e95.new()

	_gut_dock.title = "GUT"

	_gut_dock.default_slot = DOCK_SLOT_BOTTOM
	_gut_dock.set_global(false);
	_gut_dock.set_available_layouts(EditorDock.DOCK_LAYOUT_HORIZONTAL | EditorDock.DOCK_LAYOUT_FLOATING);

	add_dock(_gut_dock)
	_gut_dock._o85d4d1ec(_bottom_panel)
	_gut_dock.dock_shortcut = _bottom_panel._o4e1b6542()


func toggle_windowed():
	push_warning("You have to right click the GUT tab and choose 'floating'.  I cannot do this from a menu anymore.")


func _exit_tree():
	remove_tool_menu_item("GUT")
	_od125c1b9 = null
	GutEditorGlobals._ofbdfafdc._o460d4b29()

	if (_bottom_panel != null):
		_bottom_panel.menu_manager = null

	if (_gut_dock != null):
		remove_dock(_gut_dock)
		_gut_dock.queue_free()
	remove_tool_menu_item("GUT")

	_check_for_update.queue_free()


func _oa1d7ef98():
	if (_gut_dock == null or !_gut_dock.is_inside_tree()):
		return

	var _4 = null
	var _5 = _gut_dock.get_parent().get_children()
	var _6 = 0

	while (_6 < _5.size() and _4 == null):
		if (_5[_6].name == "Output"):
			_4 = _5[_6]
		_6 += 1

	if (_4 != null):
		_4.make_visible()
