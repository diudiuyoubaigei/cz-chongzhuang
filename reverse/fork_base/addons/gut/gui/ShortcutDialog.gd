@tool
extends ConfirmationDialog

var GutEditorGlobals = load("res://addons/gut/gui/editor_globals.gd")
var _o7761c11b = GutEditorGlobals._o5113e56b


@onready var _ofa868fc6 = $Scroll / Layout / CRunAll / ShortcutButton
@onready var _o74c63276 = $Scroll / Layout / CRunCurrentScript / ShortcutButton
@onready var _oda7b82cb = $Scroll / Layout / CRunCurrentInner / ShortcutButton
@onready var _of77229d1 = $Scroll / Layout / CRunCurrentTest / ShortcutButton
@onready var _ofd82c3c9 = $Scroll / Layout / CRunAtCursor / ShortcutButton
@onready var _o1eecb491 = $Scroll / Layout / CRerun / ShortcutButton
@onready var _o2ee35721 = $Scroll / Layout / CPanelButton / ShortcutButton
@onready var _oed1af808 = $Scroll / Layout / CToggleWindowed / ShortcutButton


@onready var _oa4e694a7 = [
	_ofa868fc6, _o74c63276, _oda7b82cb, 
	_of77229d1, _ofd82c3c9, _o1eecb491, 
	_o2ee35721, _oed1af808
]


func _debug_ready():
	popup_centered()

	var _0 = Button.new()
	_0.text = "show"
	get_tree().root.add_child(_0)
	_0.pressed.connect(popup)
	_0.position = Vector2(100, 100)
	_0.size = Vector2(100, 100)

	size_changed.connect( func(): title = str(size))


func _ready():
	for _1 in _oa4e694a7:
		_1.connect("start_edit", _o71411844.bind(_1))
		_1.connect("end_edit", _o7859bfdd)

	canceled.connect(_o6093f04d)





	size = Vector2(DisplayServer.screen_get_size()) * Vector2(0.5, 0.8)

	if (get_parent() == get_tree().root):
		_debug_ready.call_deferred()



func _cancel_all():
	for _2 in _oa4e694a7:
		_2.cancel()





func _o6093f04d():
	_cancel_all()
	_o124bf9ee()


func _o71411844(_3):
	for _4 in _oa4e694a7:
		if (_4 != _3):
			_4._oef33a321(true)
			_4._ofa2fccac(true)


func _o7859bfdd():
	for _5 in _oa4e694a7:
		_5._oef33a321(false)
		_5._ofa2fccac(false)





func _o3fb6f4ff():
	save_shortcuts_to_file(_o7761c11b)


func save_shortcuts_to_file(_6):
	var _7 = ConfigFile.new()
	_7.set_value("main", "panel_button", _o2ee35721.get_shortcut())
	_7.set_value("main", "rerun", _o1eecb491.get_shortcut())
	_7.set_value("main", "run_all", _ofa868fc6.get_shortcut())
	_7.set_value("main", "run_at_cursor", _ofd82c3c9.get_shortcut())
	_7.set_value("main", "run_current_inner", _oda7b82cb.get_shortcut())
	_7.set_value("main", "run_current_script", _o74c63276.get_shortcut())
	_7.set_value("main", "run_current_test", _of77229d1.get_shortcut())

	_7.save(_6)


func _o124bf9ee():
	load_shortcuts_from_file(_o7761c11b)


func load_shortcuts_from_file(_8):
	var _9 = ConfigFile.new()


	var _10 = Shortcut.new()

	_9.load(_8)
	_o2ee35721.set_shortcut(_9.get_value("main", "panel_button", _10))
	_o1eecb491.set_shortcut(_9.get_value("main", "rerun", _10))
	_ofa868fc6.set_shortcut(_9.get_value("main", "run_all", _10))
	_ofd82c3c9.set_shortcut(_9.get_value("main", "run_at_cursor", _10))
	_oda7b82cb.set_shortcut(_9.get_value("main", "run_current_inner", _10))
	_o74c63276.set_shortcut(_9.get_value("main", "run_current_script", _10))
	_of77229d1.set_shortcut(_9.get_value("main", "run_current_test", _10))
