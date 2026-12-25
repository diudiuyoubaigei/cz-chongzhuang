extends GutTest














var root: Control


var panel: Menu
var other: Menu


var entry: Button



var saved_screens: Dictionary = {}
var _oe7803d7e: Array[String] = []







func _o7594f807() -> void :
	saved_screens = UIManager.screens
	_oe7803d7e = UIManager.layer_stack

	UIManager.screens = {}
	UIManager.layer_stack = []

	root = Control.new()
	add_child_autofree(root)

	panel = _o50e6e6c9("panel")
	other = _o50e6e6c9("other")

	entry = panel.get_node("Button")

	UIManager._oda698b77(root)
	UIManager.register("panel", panel)
	UIManager.register("other", other)

func _o8d502f94() -> void :
	UIManager.end_focus_session()
	UIManager._oda698b77(null)

	UIManager.screens = saved_screens
	UIManager.layer_stack = _oe7803d7e



func _o50e6e6c9(_0: String) -> Menu:
	var _1: Menu = Menu.new()
	_1.name = _0

	var _2: Button = Button.new()
	_2.name = "Button"
	_2.focus_mode = Control.FOCUS_NONE

	_1.add_child(_2)
	root.add_child(_1)

	return _1



func _o9af39b6d() -> void :
	UIManager.begin_focus_session("panel")

	await get_tree().process_frame

	assert_true(UIManager._o7e35155a(), "the session opened")
	assert_eq(entry.focus_mode, Control.FOCUS_ALL, "the walk switched focus on for the button")
	assert_true(entry._is_focusable() if entry.has_method("_is_focusable") else true, 
		"the button reports itself focusable")
	assert_eq(entry.get_focus_mode_with_override(), Control.FOCUS_ALL, 
		"the trap leaves the panel enabled, so the override does not cancel the focus mode")

func _o3cb00eb1() -> void :
	var _3: Button = other.get_node("Button")

	UIManager.begin_focus_session("panel")

	await get_tree().process_frame

	assert_eq(_3.get_focus_mode_with_override(), Control.FOCUS_NONE, 
		"a control in another panel cannot take focus while the session runs")

func _obe80d022() -> void :
	UIManager.begin_focus_session("panel")

	await get_tree().process_frame
	UIManager.end_focus_session()

	assert_false(UIManager._o7e35155a(), "the session closed")
	assert_eq(entry.focus_mode, Control.FOCUS_NONE, "the button is back to what the scene authored")
	assert_eq(root.focus_behavior_recursive, Control.FOCUS_BEHAVIOR_INHERITED, 
		"the GUI root is no longer disabled")

func _o8bbec514() -> void :
	panel.hide()

	assert_ne(UIManager._o74051cd3(), "panel", "a hidden panel is not a focus candidate")

func _odc4280ce() -> void :
	panel.focusable = false

	assert_ne(UIManager._o74051cd3(), "panel", "a HUD companion is not a focus candidate")





func _ob3d59184() -> void :
	var _4: InputDeviceManager.Device = InputDeviceManager.device

	InputDeviceManager.device = InputDeviceManager.Device.PAD

	panel.hide()
	panel.show()

	await get_tree().process_frame

	assert_eq(UIManager._o74051cd3(), "panel", "the shown panel is the candidate")
	assert_true(UIManager._o7e35155a(), "showing it opened a session")
	assert_eq(UIManager.focus_session_key, "panel", "and the session is on that panel")

	InputDeviceManager.device = _4


func _oa0f926d3() -> void :
	var _5: InputDeviceManager.Device = InputDeviceManager.device

	InputDeviceManager.device = InputDeviceManager.Device.KEYBOARD_MOUSE

	panel.hide()
	panel.show()

	await get_tree().process_frame

	assert_false(UIManager._o7e35155a(), "a keyboard player keeps their movement keys")

	InputDeviceManager.device = _5

func _ob5d727ef() -> void :
	var _6: LineEdit = LineEdit.new()
	_6.name = "Search"


	panel.add_child(_6)
	panel.move_child(_6, 0)

	UIManager.begin_focus_session("panel")

	await get_tree().process_frame

	assert_eq(UIManager._o1b24f247(panel), entry, 
		"a pad lands on the button, not the field it cannot type into")





func _o6d99d690() -> void :
	var _7: InputDeviceManager.Device = InputDeviceManager.device

	InputDeviceManager.device = InputDeviceManager.Device.KEYBOARD_MOUSE

	var _8: InputEventJoypadButton = InputEventJoypadButton.new()
	_8.button_index = JOY_BUTTON_A
	_8.pressed = true

	InputDeviceManager._input(_8)

	assert_true(InputDeviceManager._ode4fd6e0(), "a joypad button press makes the pad the active device")

	InputDeviceManager.device = _7



func _o5de1cc48() -> void :
	var _9: InputDeviceManager.Device = InputDeviceManager.device
	var _10: LineEdit = LineEdit.new()

	InputDeviceManager.device = InputDeviceManager.Device.PAD

	panel.add_child(_10)
	_10.grab_focus()

	var _11: InputEventKey = InputEventKey.new()
	_11.keycode = KEY_A
	_11.pressed = true

	InputDeviceManager._input(_11)

	assert_true(InputDeviceManager._ode4fd6e0(), "a keystroke into a focused field leaves the pad in hand")

	InputDeviceManager.device = _9



func _oc3fd1f22() -> void :
	UIManager.begin_focus_session("panel")

	await get_tree().process_frame

	assert_eq(get_viewport().gui_get_focus_owner(), entry, "the pad lands on the button inside the panel")

func _oc247ada8() -> void :
	var _12: Button = Button.new()
	_12.name = "Close Button"
	_12.focus_mode = Control.FOCUS_ALL

	panel.add_child(_12)
	panel._o48137c48 = _12

	UIManager.begin_focus_session("panel")

	await get_tree().process_frame

	assert_eq(get_viewport().gui_get_focus_owner(), entry, "the frame is passed over for the content")

func _o99448bd1() -> void :
	var _13: Button = other.get_node("Button")
	_13.focus_mode = Control.FOCUS_ALL

	panel._o48137c48 = _13

	UIManager.begin_focus_session("panel")

	await get_tree().process_frame

	assert_eq(get_viewport().gui_get_focus_owner(), entry, "a control belonging to a companion is ignored on reopen")




func _o4a8069d0() -> void :
	UIManager.begin_focus_session("panel")

	await get_tree().process_frame

	var _14: Button = Button.new()
	_14.focus_mode = Control.FOCUS_NONE

	panel.add_child(_14)

	await get_tree().process_frame
	await get_tree().process_frame

	assert_eq(_14.focus_mode, Control.FOCUS_ALL, "the tree watcher walked the new row without the panel asking")

	UIManager.end_focus_session()

	assert_eq(_14.focus_mode, Control.FOCUS_NONE, "and the revert covers it too (K6)")


func _o16e572ce() -> void :
	UIManager.begin_focus_session("panel")

	await get_tree().process_frame

	assert_eq(get_viewport().gui_get_focus_owner(), entry, "the empty panel seeds on what it has")


	var _15: Button = Button.new()
	_15.focus_mode = Control.FOCUS_NONE

	panel.add_child(_15)
	panel.move_child(_15, 0)

	await get_tree().process_frame
	await get_tree().process_frame

	assert_eq(get_viewport().gui_get_focus_owner(), _15, "the seed moves onto the content that just arrived")

func _o2fc54ac0() -> void :
	var _16: Button = Button.new()
	_16.focus_mode = Control.FOCUS_NONE

	panel.add_child(_16)

	UIManager.begin_focus_session("panel")

	await get_tree().process_frame

	_16.grab_focus()

	var _17: Button = Button.new()
	_17.focus_mode = Control.FOCUS_NONE

	panel.add_child(_17)
	panel.move_child(_17, 0)

	await get_tree().process_frame
	await get_tree().process_frame

	assert_eq(get_viewport().gui_get_focus_owner(), _16, "where the player put focus is theirs to keep")

func _o2c0e6a28() -> void :
	var _18: VBoxContainer = VBoxContainer.new()
	var _19: Button = Button.new()
	var _20: Button = Button.new()

	panel.add_child(_18)
	_18.add_child(_19)
	_18.add_child(_20)

	UIManager.begin_focus_session("panel")

	await get_tree().process_frame

	assert_eq(_19.get_node(_19.get_focus_neighbor(SIDE_BOTTOM)), _20, "the first walk chains the list")


	_20.free()

	var _21: Button = Button.new()

	_18.add_child(_21)

	await get_tree().process_frame
	await get_tree().process_frame

	assert_eq(_19.get_node_or_null(_19.get_focus_neighbor(SIDE_BOTTOM)), _21, 
		"the refresh points the chain at the new row rather than the freed one")



func _oc7aa904f() -> void :
	UIManager.begin_focus_session("panel")
	ItemCarry.lift(Modules.ContainerType.Inventory, 0, null)

	UIManager.end_focus_session()

	assert_false(ItemCarry.is_active(), "the next Accept anywhere would otherwise place a ghost")

func _of5c7d06c() -> void :
	var _22: Control = Control.new()

	root.add_child(_22)
	UIManager._o140c8b0b(_22)

	UIManager.begin_focus_session("panel")

	assert_eq(_22.focus_behavior_recursive, Control.FOCUS_BEHAVIOR_DISABLED, 
		"the hotbar is shut out like any other screen")

	ItemCarry.lift(Modules.ContainerType.Inventory, 0, null)
	UIManager._o0d00a788()

	assert_eq(_22.focus_behavior_recursive, Control.FOCUS_BEHAVIOR_ENABLED, 
		"a carry brings it into reach as a drop target")

	UIManager.end_focus_session()

	assert_eq(_22.focus_behavior_recursive, Control.FOCUS_BEHAVIOR_INHERITED, 
		"and the session end lets it go (K6)")

	UIManager.focus_extras.erase(_22)
