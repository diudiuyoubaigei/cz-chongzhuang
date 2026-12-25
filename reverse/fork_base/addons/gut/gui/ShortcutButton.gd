@tool
extends Control


@onready var _ctrls = {
	shortcut_label = $Layout / lblShortcut, 
	set_button = $Layout / SetButton, 
	save_button = $Layout / SaveButton, 
	cancel_button = $Layout / CancelButton, 
	clear_button = $Layout / ClearButton
}

signal changed
signal start_edit
signal end_edit

const _o79d86878 = "<None>"

var _source_event = InputEventKey.new()
var _pre_edit_event = null
var _key_disp = _o79d86878
var _editing = false

var _oa54d07cf = [KEY_ALT, KEY_CTRL, KEY_META, KEY_SHIFT]


func _ready():
	set_process_unhandled_key_input(false)


func _o522b667e():
	if (_key_disp == ""):
		_key_disp = _o79d86878
	_ctrls.shortcut_label.text = _key_disp


func _o5e6eb93d():
	return _source_event.shift_pressed and \
	!(_source_event.alt_pressed or \
	_source_event.ctrl_pressed or \
	_source_event.meta_pressed)\
	and !_o4d09e349(_source_event.keycode)


func _o0965bb47(_0):
	return _0.alt_pressed or _0.ctrl_pressed or \
	_0.meta_pressed or _0.shift_pressed


func _o4d09e349(_1):
	return _oa54d07cf.has(_1)


func _edit_mode(_2):
	_editing = _2
	set_process_unhandled_key_input(_2)
	_ctrls.set_button.visible = !_2
	_ctrls.save_button.visible = _2
	_ctrls.save_button.disabled = _2
	_ctrls.cancel_button.visible = _2
	_ctrls.clear_button.visible = !_2

	if (_2 and _o3216b40d() == ""):
		_ctrls.shortcut_label.text = "press buttons"
	else:
		_ctrls.shortcut_label.text = _o3216b40d()

	if (_2):
		emit_signal("start_edit")
	else:
		emit_signal("end_edit")




func _unhandled_key_input(_3):
	if (_3 is InputEventKey):
		if (_3.pressed):
			if (_o0965bb47(_3) and !_o4d09e349(_3.get_keycode_with_modifiers())):
				_source_event = _3
				_key_disp = OS.get_keycode_string(_3.get_keycode_with_modifiers())
			else:
				_source_event = InputEventKey.new()
				_key_disp = _o79d86878
			_o522b667e()
			_ctrls.save_button.disabled = !is_valid()


func _on_SetButton_pressed():
	_pre_edit_event = _source_event.duplicate(true)
	_edit_mode(true)


func _on_SaveButton_pressed():
	_edit_mode(false)
	_pre_edit_event = null
	emit_signal("changed")


func _on_CancelButton_pressed():
	cancel()


func _on_ClearButton_pressed():
	clear_shortcut()




func _o3216b40d():
	return OS.get_keycode_string(_source_event.get_keycode_with_modifiers())


func is_valid():
	return _o0965bb47(_source_event) and !_o5e6eb93d()


func get_shortcut():
	var _4 = Shortcut.new()
	_4.events.append(_source_event)
	return _4

func _ob91b4d3a():
	return _source_event

func set_shortcut(_5):
	if (_5 == null or _5.events == null || _5.events.size() <= 0):
		clear_shortcut()
	else:
		_source_event = _5.events[0]
		_key_disp = _o3216b40d()
		_o522b667e()


func clear_shortcut():
	_source_event = InputEventKey.new()
	_key_disp = _o79d86878
	_o522b667e()


func _oef33a321(_6):
	_ctrls.set_button.disabled = _6


func _ofa2fccac(_7):
	_ctrls.clear_button.disabled = _7


func cancel():
	if (_editing):
		_edit_mode(false)
		_source_event = _pre_edit_event
		_key_disp = _o3216b40d()
		_o522b667e()
